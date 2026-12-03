# Flutter deployment configuration

This guide covers Flutter client configuration for local, CI, and Android builds. Keep server credentials in the server's secret manager; never pass them to Flutter with `--dart-define` or include them in app assets.

## Build-time values

The app reads these values through `String.fromEnvironment` in `lib/core/config/app_config.dart`:

| Define | Purpose | Default / accepted values |
|---|---|---|
| `API_BASE_URL` | HTTPS API origin | `https://smart-teachererp.runasp.net`; set to the deployment's HTTPS API origin when different. `ApiConstants` appends `/api/`. |
| `GOOGLE_SERVER_CLIENT_ID` | Google Sign-In OAuth web/server client ID | The project's configured client ID in `AppConfig`; replace it for another Firebase/OAuth project. This is a public client identifier, not a client secret. |
| `PAYMOB_INTEGRATIONS` | Methods shown in the in-app Paymob selector | Currently only `VpcOnlineNonShopify` is enabled in the UI. `UigOnlineNewNonShopify` and `CashCashChannel` remain supported by the existing API code but are hidden because their tests failed. CAGG and Shopify are excluded. |
| `PAYMOB_BASE_URL` | Paymob Unified Checkout origin | `https://accept.paymob.com`; use HTTPS. |

Example Android release build:

```powershell
flutter build apk --release `
  --dart-define=API_BASE_URL=https://smart-teachererp.runasp.net `
  --dart-define=GOOGLE_SERVER_CLIENT_ID=YOUR_OAUTH_WEB_CLIENT_ID
```

To choose which configured Paymob integrations students can select in the app:

```powershell
flutter build apk --release `
  --dart-define=API_BASE_URL=https://smart-teachererp.runasp.net `
  --dart-define=GOOGLE_SERVER_CLIENT_ID=YOUR_OAUTH_WEB_CLIENT_ID `
  --dart-define=PAYMOB_INTEGRATIONS=VpcOnlineNonShopify `
  --dart-define=PAYMOB_BASE_URL=https://accept.paymob.com
```

Paymob private credentials and webhook signing secrets belong only on the backend. Configure `Paymob__ApiKey`, `Paymob__SecretKey`, `Paymob__HmacSecret`, the matching backend integration IDs, and public HTTPS callback/redirect URLs in the backend host's environment settings. The UI currently shows only VPC Online. UIG Online New and Cash Channel mappings remain in code but are intentionally excluded from the client allow-list until their Sandbox failures are resolved. CAGG and Shopify are also excluded. Keep the selected UI method, backend integration ID, and Paymob key mode (Test/Live) aligned. The app sends one selected integration per payment attempt, embeds Paymob Unified Checkout in an in-app WebView, and relies on the backend webhook as the source of truth. It does not contain Paymob server credentials.

## Firebase client configuration

FCM initialization uses the generated `lib/firebase_options.dart` and Android's `android/app/google-services.json`. Generate both for the intended Firebase project with FlutterFire configuration before building that deployment. These deployment-specific files must be present in a clean checkout or generated/provided by CI before compiling.

Firebase app configuration contains project/app identifiers and a Firebase client API key. These are public client configuration, not service-account credentials. Restrict Firebase API keys to the required Firebase APIs, and protect data with Firebase Security Rules and App Check. Never add a service-account JSON, private key, or server credential to the Flutter app.

## Logging and data handling

- API debug logs contain method, route path with numeric/UUID resource identifiers redacted, request ID, status, and the backend's stable error code. They do not log request/response bodies, authorization headers, backend error messages, or transport exception text.
- Firebase registration logs contain event names and error plugin/code or runtime type only. They do not log FCM registration tokens or exception messages.
- Do not add access tokens, refresh tokens, passwords, OTPs, invitation/QR credentials, payment client secrets, or personal profile/payment data to logs, crash reports, analytics, URLs, or build defines.
- Use HTTPS for the API and hosted checkout in production. Restrict Google API keys and OAuth client IDs to the intended project/application, and configure production credentials on their owning server/provider.

## Android release signing

Release builds use the `release` signing config and read `android/key.properties`, which is ignored by `android/.gitignore`. Provide `storeFile`, `storePassword`, `keyAlias`, and `keyPassword` there for a local release build. Keep the keystore file and these values in a secret manager or CI secret store; never commit them. The repository has no release keystore, so this workspace only verified the debug APK build. See [Flutter's Android app signing guide](https://flutter.dev/to/reference-keystore).

Firebase references: [Firebase API key guidance](https://firebase.google.com/docs/projects/api-keys) and [FlutterFire setup](https://firebase.google.com/docs/flutter/setup).
