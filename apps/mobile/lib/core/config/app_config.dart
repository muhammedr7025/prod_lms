import 'package:flutter/foundation.dart';

/// Build-time configuration, read from `--dart-define` (see README).
///
/// * `API_BASE_URL` — where requests go. Either the API itself
///   (`http://10.0.2.2:4300` from the Android emulator) or the web origin, whose
///   Next.js server proxies `/api/*` (production: `https://learner.exatechlearninghub.com`).
/// * `WEB_ORIGIN` — the origin Better Auth trusts (the API's `WEB_ORIGIN`). Sent
///   as the `Origin` header so `/api/auth/*` accepts cookie-bearing POSTs
///   (sign-out, change-password). Defaults to the origin of `API_BASE_URL`.
/// * `DEMO` — show the seeded demo personas on the sign-in screen (only when the
///   server also reports demo mode). Never set it for a store build.
@immutable
class AppConfig {
  const AppConfig({
    required this.apiBaseUrl,
    required this.webOrigin,
    required this.demo,
    this.connectTimeout = const Duration(seconds: 12),
    this.receiveTimeout = const Duration(seconds: 30),
  });

  factory AppConfig.fromEnvironment() {
    const base = String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:4300');
    const origin = String.fromEnvironment('WEB_ORIGIN');
    const demo = bool.fromEnvironment('DEMO');
    final baseUri = Uri.parse(_trimSlash(base));
    return AppConfig(
      apiBaseUrl: baseUri,
      webOrigin: origin.isEmpty ? originOf(baseUri) : _trimSlash(origin),
      demo: demo,
    );
  }

  final Uri apiBaseUrl;
  final String webOrigin;
  final bool demo;
  final Duration connectTimeout;
  final Duration receiveTimeout;

  /// Absolute URL for a server path such as `/api/documents/…pdf`.
  Uri resolve(String path) => apiBaseUrl.resolve(path);

  /// Absolute URL on the web app (e.g. the hosted Razorpay checkout page).
  Uri webUrl(String path) => Uri.parse(webOrigin).resolve(path);

  static String originOf(Uri u) => '${u.scheme}://${u.host}${u.hasPort ? ':${u.port}' : ''}';

  static String _trimSlash(String s) => s.endsWith('/') ? s.substring(0, s.length - 1) : s;
}
