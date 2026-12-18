import 'package:exatech_portal/core/network/session_cookie_store.dart';
import 'package:exatech_portal/core/storage/key_value_store.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 18, 10);

  group('parseSetCookie', () {
    test('reads name, value and Max-Age', () {
      final c = SessionCookieStore.parseSetCookie('exa.session_token=abc.def; Max-Age=2592000; Path=/; HttpOnly; SameSite=Lax', now)!;
      expect(c.name, 'exa.session_token');
      expect(c.value, 'abc.def');
      expect(c.expiresAt, now.add(const Duration(days: 30)));
    });

    test('reads Expires and unquotes values', () {
      final c = SessionCookieStore.parseSetCookie('a="q"; Expires=Wed, 13 Jan 2027 22:23:01 GMT', now)!;
      expect(c.value, 'q');
      expect(c.expiresAt, DateTime.utc(2027, 1, 13, 22, 23, 1));
    });

    test('Max-Age wins over Expires', () {
      final c = SessionCookieStore.parseSetCookie('a=b; Expires=Wed, 13 Jan 2027 22:23:01 GMT; Max-Age=0', now)!;
      expect(c.isExpired(now), isTrue);
    });

    test('rejects malformed headers', () {
      expect(SessionCookieStore.parseSetCookie('novalue', now), isNull);
      expect(SessionCookieStore.parseSetCookie('=x', now), isNull);
    });
  });

  test('stores, persists, restores and deletes the session', () async {
    final kv = InMemoryKeyValueStore();
    final jar = SessionCookieStore(kv, clock: () => now);
    await jar.load();
    expect(jar.hasSession, isFalse);
    expect(jar.header(), isNull);

    await jar.applySetCookie(['exa.session_token=tok; Max-Age=600; HttpOnly', 'exa.session_data=d; Max-Age=300']);
    expect(jar.hasSession, isTrue);
    expect(jar.header(), 'exa.session_token=tok; exa.session_data=d');

    final restored = SessionCookieStore(kv, clock: () => now.add(const Duration(minutes: 6)));
    await restored.load();
    expect(restored.hasSession, isTrue);
    expect(restored.header(), 'exa.session_token=tok', reason: 'session_data expired after 5 minutes');

    await restored.applySetCookie(['exa.session_token=; Max-Age=0']);
    expect(restored.hasSession, isFalse);
    expect(await kv.read(SessionCookieStore.storageKey), isNull);
  });

  test('a corrupt stored jar starts signed out', () async {
    final kv = InMemoryKeyValueStore();
    await kv.write(SessionCookieStore.storageKey, '{not json');
    final jar = SessionCookieStore(kv, clock: () => now);
    await jar.load();
    expect(jar.hasSession, isFalse);
    expect(await kv.read(SessionCookieStore.storageKey), isNull);
  });
}
