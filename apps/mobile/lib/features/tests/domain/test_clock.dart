import 'package:flutter/foundation.dart';

/// Countdown that trusts the server's clock: the offset between the server's
/// `serverNow` and the phone's clock at the moment the response arrived is
/// applied to every tick, so a phone set 10 minutes fast still shows the
/// right time left. The server enforces the deadline regardless.
@immutable
class TestClock {
  TestClock({required this.deadlineAt, required DateTime serverNow, required DateTime receivedAt})
      : offset = serverNow.toUtc().difference(receivedAt.toUtc());

  final DateTime deadlineAt;

  /// server time − device time.
  final Duration offset;

  DateTime serverTime(DateTime deviceNow) => deviceNow.toUtc().add(offset);

  Duration remaining(DateTime deviceNow) {
    final left = deadlineAt.toUtc().difference(serverTime(deviceNow));
    return left.isNegative ? Duration.zero : left;
  }

  bool isOver(DateTime deviceNow) => remaining(deviceNow) == Duration.zero;
}
