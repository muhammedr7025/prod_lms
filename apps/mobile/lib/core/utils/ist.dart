/// Calendar dates travel as `YYYY-MM-DD` strings in IST (UTC+05:30, no DST),
/// instants as ISO strings. The server pre-formats nearly every label; these
/// helpers cover the few client-side needs (date pickers, countdowns).
abstract final class Ist {
  static const offset = Duration(hours: 5, minutes: 30);

  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

  /// Wall-clock IST for an instant, as a UTC-flagged DateTime holding IST fields.
  static DateTime wall(DateTime instant) => instant.toUtc().add(offset);

  /// Today's calendar date in IST.
  static String today([DateTime? now]) => toDate(wall(now ?? DateTime.now()));

  static String addDays(String date, int days) => toDate(parseDate(date).add(Duration(days: days)));

  /// `2026-12-18` → DateTime.utc(2026, 12, 18).
  static DateTime parseDate(String date) {
    final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(date);
    if (m == null) throw FormatException('Use YYYY-MM-DD', date);
    return DateTime.utc(int.parse(m.group(1)!), int.parse(m.group(2)!), int.parse(m.group(3)!));
  }

  static String toDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// `2026-12-18` → `Fri 18 Dec`.
  static String formatDayMonth(String date) {
    final d = parseDate(date);
    return '${_days[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';
  }

  /// `10:24` (IST) for an instant.
  static String formatTime(DateTime instant) {
    final w = wall(instant);
    return '${w.hour.toString().padLeft(2, '0')}:${w.minute.toString().padLeft(2, '0')}';
  }

  /// Countdown text: `19:59`, `1:04:09`.
  static String formatCountdown(Duration d) {
    final total = d.isNegative ? 0 : d.inSeconds;
    final h = total ~/ 3600;
    final m = (total % 3600) ~/ 60;
    final s = total % 60;
    final mm = m.toString().padLeft(2, '0');
    final ss = s.toString().padLeft(2, '0');
    return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
  }

  /// "2 h", "Yesterday"… for notifications without a server label.
  static String relative(DateTime instant, [DateTime? now]) {
    final diff = (now ?? DateTime.now()).toUtc().difference(instant.toUtc());
    if (diff.inMinutes < 1) return 'now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min';
    if (diff.inHours < 24) return '${diff.inHours} h';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays} days';
    return formatDayMonth(toDate(wall(instant)));
  }
}
