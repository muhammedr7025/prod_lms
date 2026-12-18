import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'core/network/api_exception.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(retry: retryTransient, child: ExatechApp()));
}

/// Providers retry only transient failures (offline, timeouts, 5xx) — twice,
/// with backoff. A 4xx is an answer, not a hiccup, and is shown at once.
Duration? retryTransient(int retryCount, Object error) {
  if (error is ApiException && error.isTransient && retryCount < 2) return Duration(milliseconds: 500 * (1 << retryCount));
  return null;
}
