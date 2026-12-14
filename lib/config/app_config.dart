import 'package:flutter/foundation.dart';

/// Central switches for the prototype. Change values here, not in widgets.
class AppConfig {
  AppConfig._();

  // AANPASBARE PWS-INHOUD: naam en ondertitel van de app.
  static const String appTitle = 'MISSIE MARKET GARDEN';
  static const String appSubtitle = 'Een interactieve historische fietsmissie';
  static const String appVersion = '0.1.0';

  /// Testhulpmiddelen zijn uitsluitend in een debug-build toegestaan.
  /// Ook opgeslagen ontgrendeling mag deze grens niet omzeilen.
  static const bool developerToolsAllowed = kDebugMode;

  /// Zet op false om in debug alleen toegang via zeven tikken te gebruiken.
  static const bool developerMode = developerToolsAllowed;

  /// Alle locaties, missies en de eindmissie staan direct open, zonder GPS.
  /// Zet op false om de route weer stap voor stap te ontgrendelen.
  static bool unlockAll = true;

  static const bool enablePreQuiz = true;
  static const bool enablePostQuiz = true;

  /// Standaard GPS-straal als een locatie zelf geen straal opgeeft.
  static const double defaultGpsRadius = 40;

  /// Maximale extra tolerantie (meters) die we geven op basis van de
  /// gemelde GPS-nauwkeurigheid. Zie GpsService.evaluate.
  static const double maxAccuracyBonusMeters = 30;

  /// Boven deze onnauwkeurigheid (meters) vertrouwen we de meting niet.
  static const double maxAcceptedAccuracyMeters = 100;

  static const Duration gpsTimeout = Duration(seconds: 20);

  /// Verhoog dit getal als het opslagmodel verandert: oude voortgang wordt
  /// dan bij de volgende start automatisch gewist.
  static const int storageVersion = 1;

  /// Gebruikt door OpenStreetMap om de app te identificeren.
  static const String mapUserAgentPackage = 'nl.pws.market_garden';
}
