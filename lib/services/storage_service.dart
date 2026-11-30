import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_config.dart';
import '../models/progress_model.dart';

/// The only place that touches SharedPreferences.
class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  static const _progressKey = 'progress';
  static const _versionKey = 'storageVersion';
  static const _progressV2Key = 'progress_v2';
  static const _recoveryKey = 'progress_v2_recovery_backup';

  Future<void> _writeQueue = Future<void>.value();
  bool _loaded = false;
  bool _futureVersionPresent = false;
  String? _corruptV2;
  String? _loadWarning;

  bool get hasLoadedProgress => _loaded;
  String? get loadWarning => _loadWarning;

  ProgressState loadProgress() {
    _loaded = true;
    _futureVersionPresent = false;
    _corruptV2 = null;
    _loadWarning = null;
    final current = _prefs.get(_progressV2Key);
    if (current != null) {
      try {
        if (current is! String) throw const FormatException();
        final envelope = jsonDecode(current) as Map<String, dynamic>;
        final version = envelope['schemaVersion'];
        if (version is int && version > 2) {
          _futureVersionPresent = true;
          _loadWarning =
              'Deze voortgang hoort bij een nieuwere appversie. De gegevens '
              'blijven behouden; opslaan is in deze versie geblokkeerd.';
        } else {
          if (version != 2) throw const FormatException();
          return ProgressState.fromJson(
            (envelope['progress'] as Map).cast<String, dynamic>(),
          );
        }
      } catch (_) {
        _corruptV2 = current is String ? current : jsonEncode(current);
        _loadWarning =
            'De nieuwste voortgang kon niet worden gelezen. Waar mogelijk '
            'is de oude stand geladen. De oorspronkelijke gegevens blijven '
            'bewaard; controleer de voortgang voordat je verdergaat.';
      }
    }

    // V1 wordt alleen gelezen. Normaal opslaan schrijft de oude sleutels niet.
    try {
      if (_prefs.getInt(_versionKey) != AppConfig.storageVersion) {
        return const ProgressState();
      }
      final raw = _prefs.getString(_progressKey);
      if (raw == null) return const ProgressState();
      return ProgressState.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      _loadWarning ??=
          'Opgeslagen voortgang kon niet worden gelezen. De oorspronkelijke '
          'gegevens zijn niet verwijderd. Controleer of herstel nodig is.';
      return const ProgressState();
    }
  }

  Future<void> saveProgress(ProgressState state) => _enqueue(() async {
    if (!_loaded) loadProgress();
    if (_futureVersionPresent) {
      throw StateError('Nieuwere voortgang wordt niet overschreven.');
    }
    // Een onleesbare V2-stand blijft terugvindbaar naast de originele V1.
    final corrupt = _corruptV2;
    if (corrupt != null && !_prefs.containsKey(_recoveryKey)) {
      _checkWrite(await _prefs.setString(_recoveryKey, corrupt));
    }
    final encoded = jsonEncode({
      'schemaVersion': 2,
      'progress': state.toJson(),
    });
    _checkWrite(await _prefs.setString(_progressV2Key, encoded));
    _corruptV2 = null;
    _loadWarning = null;
  });

  /// Alleen de expliciete reset wist ook de oude voortgang en herstelkopie.
  Future<void> clear() => _enqueue(() async {
    for (final key in [
      _progressV2Key,
      _recoveryKey,
      _progressKey,
      _versionKey,
    ]) {
      if (_prefs.containsKey(key)) _checkWrite(await _prefs.remove(key));
    }
    _futureVersionPresent = false;
    _corruptV2 = null;
    _loadWarning = null;
    _loaded = true;
  });

  Future<void> _enqueue(Future<void> Function() operation) {
    final result = _writeQueue.then((_) => operation());
    // Een mislukte schrijfactie mag een latere herstelpoging niet blokkeren.
    _writeQueue = result.then<void>(
      (_) {},
      onError: (Object _, StackTrace __) {},
    );
    return result;
  }

  static void _checkWrite(bool succeeded) {
    if (!succeeded)
      throw StateError('De lokale opslag meldde een schrijffout.');
  }

  /// Raw dump for Developer Mode.
  Map<String, Object?> debugDump() => {
    for (final k in _prefs.getKeys()) k: _prefs.get(k),
  };
}
