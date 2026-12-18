import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../storage/key_value_store.dart';

/// One cookie as the server set it (only what a single-host client needs).
@immutable
class StoredCookie {
  const StoredCookie({required this.name, required this.value, this.expiresAt});

  factory StoredCookie.fromJson(Map<String, Object?> json) => StoredCookie(
        name: json['n']! as String,
        value: json['v']! as String,
        expiresAt: json['e'] == null ? null : DateTime.fromMillisecondsSinceEpoch(json['e']! as int, isUtc: true),
      );

  final String name;
  final String value;

  /// `null` = session cookie (kept until sign-out; the server enforces expiry).
  final DateTime? expiresAt;

  bool isExpired(DateTime now) => expiresAt != null && !expiresAt!.isAfter(now);

  Map<String, Object?> toJson() => {'n': name, 'v': value, 'e': expiresAt?.millisecondsSinceEpoch};
}

/// A minimal cookie jar for the Better Auth session (`exa.session_token`,
/// `__Secure-exa.session_token` in production), persisted in secure storage.
///
/// The client talks to exactly one host (the configured API base URL), so
/// cookies are not scoped by domain/path: every request to that host carries
/// them. Signed note links and other third-party URLs are opened outside Dio
/// and never see these cookies.
class SessionCookieStore {
  SessionCookieStore(this._store, {DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  static const storageKey = 'exa.cookies.v1';

  final KeyValueStore _store;
  final DateTime Function() _clock;
  final Map<String, StoredCookie> _cookies = {};
  bool _loaded = false;

  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    final raw = await _store.read(storageKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final list = (jsonDecode(raw) as List<Object?>).cast<Map<String, Object?>>();
      for (final c in list.map(StoredCookie.fromJson)) {
        if (!c.isExpired(_clock().toUtc())) _cookies[c.name] = c;
      }
    } on Object {
      // Corrupt entry (e.g. after a downgrade): start signed out.
      await _store.delete(storageKey);
    }
  }

  /// Whether a Better Auth session token is present (it may still be revoked server-side).
  bool get hasSession {
    final now = _clock().toUtc();
    return _cookies.values.any((c) => c.name.endsWith('session_token') && !c.isExpired(now));
  }

  /// Value for the `Cookie` request header, or null when there is nothing to send.
  String? header() {
    final now = _clock().toUtc();
    final live = _cookies.values.where((c) => !c.isExpired(now)).toList();
    if (live.isEmpty) return null;
    return live.map((c) => '${c.name}=${c.value}').join('; ');
  }

  /// Applies `Set-Cookie` response headers (a `Max-Age=0` or past `Expires` deletes).
  Future<void> applySetCookie(Iterable<String> headers) async {
    var changed = false;
    final now = _clock().toUtc();
    for (final h in headers) {
      final parsed = parseSetCookie(h, now);
      if (parsed == null) continue;
      if (parsed.value.isEmpty || parsed.isExpired(now)) {
        changed |= _cookies.remove(parsed.name) != null;
      } else {
        _cookies[parsed.name] = parsed;
        changed = true;
      }
    }
    if (changed) await _persist();
  }

  Future<void> clear() async {
    _cookies.clear();
    await _store.delete(storageKey);
  }

  Future<void> _persist() async {
    final now = _clock().toUtc();
    final live = _cookies.values.where((c) => !c.isExpired(now)).map((c) => c.toJson()).toList();
    if (live.isEmpty) {
      await _store.delete(storageKey);
    } else {
      await _store.write(storageKey, jsonEncode(live));
    }
  }

  /// Parses one `Set-Cookie` header value. Returns null for malformed input.
  @visibleForTesting
  static StoredCookie? parseSetCookie(String header, DateTime nowUtc) {
    final parts = header.split(';');
    final first = parts.first.trim();
    final eq = first.indexOf('=');
    if (eq <= 0) return null;
    final name = first.substring(0, eq).trim();
    var value = first.substring(eq + 1).trim();
    if (value.length >= 2 && value.startsWith('"') && value.endsWith('"')) value = value.substring(1, value.length - 1);
    DateTime? expires;
    int? maxAge;
    for (final attr in parts.skip(1)) {
      final i = attr.indexOf('=');
      final key = (i < 0 ? attr : attr.substring(0, i)).trim().toLowerCase();
      final v = i < 0 ? '' : attr.substring(i + 1).trim();
      if (key == 'max-age') maxAge = int.tryParse(v);
      if (key == 'expires') expires = _parseHttpDate(v);
    }
    // Max-Age wins over Expires (RFC 6265 §5.3).
    if (maxAge != null) expires = nowUtc.add(Duration(seconds: maxAge));
    return StoredCookie(name: name, value: value, expiresAt: expires);
  }

  static const _months = {
    'jan': 1, 'feb': 2, 'mar': 3, 'apr': 4, 'may': 5, 'jun': 6, //
    'jul': 7, 'aug': 8, 'sep': 9, 'oct': 10, 'nov': 11, 'dec': 12,
  };

  /// `Wed, 21 Oct 2026 07:28:00 GMT` (RFC 1123; dashes tolerated).
  static DateTime? _parseHttpDate(String s) {
    final m = RegExp(r'(\d{1,2})[ -]([A-Za-z]{3})[ -](\d{2,4}) (\d{2}):(\d{2}):(\d{2})').firstMatch(s);
    if (m == null) return null;
    final month = _months[m.group(2)!.toLowerCase()];
    if (month == null) return null;
    var year = int.parse(m.group(3)!);
    if (year < 100) year += year < 70 ? 2000 : 1900;
    return DateTime.utc(year, month, int.parse(m.group(1)!), int.parse(m.group(4)!), int.parse(m.group(5)!), int.parse(m.group(6)!));
  }
}
