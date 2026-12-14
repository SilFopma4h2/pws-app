import 'dart:async';

import 'package:market_garden/config/app_config.dart';

/// De bestaande tests controleren de stapsgewijze ontgrendeling.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  AppConfig.unlockAll = false;
  await testMain();
}
