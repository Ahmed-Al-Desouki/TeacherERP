class AppConfig {
  const AppConfig._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://runasp.net',
  );

  static const String googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
    defaultValue:
        '60657650272-rnp7205mrt832llr0a66jj5j6tpa7c38.apps.googleusercontent.com',
  );

  static const String googleClientId = String.fromEnvironment(
    'GOOGLE_CLIENT_ID',
    defaultValue: '',
  );

  static const String paymobIntegration = String.fromEnvironment(
    'PAYMOB_INTEGRATION',
    defaultValue: '',
  );

  static const String paymobBaseUrl = String.fromEnvironment(
    'PAYMOB_BASE_URL',
    defaultValue: 'https://accept.paymob.com',
  );

  static String? get paymobOnlineIntegration => switch (paymobIntegration) {
    'CaggOnlineNonShopify' ||
    'UigOnlineNewNonShopify' ||
    'VpcOnlineNonShopify' => paymobIntegration,
    _ => null,
  };
}
