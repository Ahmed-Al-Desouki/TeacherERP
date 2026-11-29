import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/config/app_config.dart';

class GoogleIdentityConfigurationException implements Exception {
  const GoogleIdentityConfigurationException();
}

class GoogleIdentityDataSource {
  Future<void>? _initialization;

  Future<String?> obtainIdToken() async {
    final serverClientId = AppConfig.googleServerClientId.trim();
    if (serverClientId.isEmpty) {
      throw const GoogleIdentityConfigurationException();
    }

    await (_initialization ??= GoogleSignIn.instance.initialize(
      clientId: AppConfig.googleClientId.trim().isEmpty
          ? null
          : AppConfig.googleClientId.trim(),
      serverClientId: serverClientId,
    ));

    if (!GoogleSignIn.instance.supportsAuthenticate()) {
      throw const GoogleIdentityConfigurationException();
    }

    try {
      final account = await GoogleSignIn.instance.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        throw const GoogleIdentityConfigurationException();
      }
      return idToken;
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) return null;
      if (error.code == GoogleSignInExceptionCode.clientConfigurationError ||
          error.code == GoogleSignInExceptionCode.providerConfigurationError) {
        throw const GoogleIdentityConfigurationException();
      }
      rethrow;
    }
  }
}
