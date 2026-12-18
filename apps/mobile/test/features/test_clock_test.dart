import 'package:exatech_portal/features/tests/domain/test_clock.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final serverNow = DateTime.utc(2026, 12, 18, 10);
  final deadline = serverNow.add(const Duration(minutes: 15));

  test('uses the server clock even when the phone runs fast', () {
    final phoneNow = serverNow.add(const Duration(minutes: 10)); // phone 10 min fast
    final clock = TestClock(deadlineAt: deadline, serverNow: serverNow, receivedAt: phoneNow);
    expect(clock.remaining(phoneNow), const Duration(minutes: 15));
    expect(clock.remaining(phoneNow.add(const Duration(minutes: 5))), const Duration(minutes: 10));
  });

  test('never goes negative and reports over', () {
    final clock = TestClock(deadlineAt: deadline, serverNow: serverNow, receivedAt: serverNow);
    final later = serverNow.add(const Duration(minutes: 20));
    expect(clock.remaining(later), Duration.zero);
    expect(clock.isOver(later), isTrue);
    expect(clock.isOver(serverNow), isFalse);
  });
}
