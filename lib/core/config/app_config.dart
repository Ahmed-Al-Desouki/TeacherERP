class AppConfig {
  const AppConfig._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://smart-teachererp.runasp.net',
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

  static const String paymobIntegrationsRaw = String.fromEnvironment(
    'PAYMOB_INTEGRATIONS',
    defaultValue: 'VpcOnlineNonShopify',
  );

  static const String paymobBaseUrl = String.fromEnvironment(
    'PAYMOB_BASE_URL',
    defaultValue: 'https://accept.paymob.com',
  );

  static List<String> get paymobIntegrations {
    const supported = {'VpcOnlineNonShopify'};
    final configured = paymobIntegrationsRaw
        .split(',')
        .map((integration) => integration.trim())
        .where((integration) => supported.contains(integration))
        .toSet();
    return [
      for (final integration in const ['VpcOnlineNonShopify'])
        if (configured.contains(integration)) integration,
    ];
  }
}
