import 'dart:ui';

import 'package:flutter/foundation.dart';

class AppDiagnostics {
  AppDiagnostics._();

  static bool _initialized = false;

  static void initialize() {
    if (_initialized) return;
    _initialized = true;

    final previousFlutterErrorHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (previousFlutterErrorHandler != null) {
        previousFlutterErrorHandler(details);
      } else {
        FlutterError.presentError(details);
      }
      _record(details.exception.runtimeType);
    };

    final previousPlatformErrorHandler = PlatformDispatcher.instance.onError;
    PlatformDispatcher.instance.onError = (error, stackTrace) {
      _record(error.runtimeType);
      return previousPlatformErrorHandler?.call(error, stackTrace) ?? false;
    };
  }

  static void _record(Type errorType) {
    if (kDebugMode) {
      debugPrint('[AppDiagnostics] Unhandled error type: $errorType');
    }
  }
}
