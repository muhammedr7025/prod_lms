/// Awaits [future] and swallows its error — for pull-to-refresh, where the
/// provider's own state already shows the failure.
Future<void> settle(Future<Object?> future) => future.then((_) {}, onError: (Object _) {});
