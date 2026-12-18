/// Money is integer paise end to end (as in `@exatech/domain`). These helpers
/// only format and parse for display — amounts are always recomputed by the server.
abstract final class Money {
  static const paisePerRupee = 100;

  /// `₹15,000`, `₹1,23,456`, `−₹500` (Indian grouping, whole rupees, half up).
  /// With [exact], keeps paise when present: `₹1,234.50`.
  static String formatInr(int paise, {bool exact = false}) {
    final neg = paise < 0;
    final abs = paise.abs();
    final String body;
    if (exact && abs % paisePerRupee != 0) {
      final rupees = abs ~/ paisePerRupee;
      final fraction = (abs % paisePerRupee).toString().padLeft(2, '0');
      body = '${groupIndian(rupees)}.$fraction';
    } else {
      body = groupIndian((abs + paisePerRupee ~/ 2) ~/ paisePerRupee);
    }
    return '${neg ? '−' : ''}₹$body';
  }

  /// `₹48.6L` / `₹2.4Cr` / `₹68,000`.
  static String formatInrCompact(int paise) {
    final neg = paise < 0 ? '−' : '';
    final rupees = paise.abs() / paisePerRupee;
    if (rupees >= 10000000) return '$neg₹${_trim1(rupees / 10000000)}Cr';
    if (rupees >= 100000) return '$neg₹${_trim1(rupees / 100000)}L';
    return '$neg₹${groupIndian(rupees.round())}';
  }

  /// 1234567 → `12,34,567` (last three digits, then pairs).
  static String groupIndian(int n) {
    final s = n.abs().toString();
    if (s.length <= 3) return n < 0 ? '-$s' : s;
    final last3 = s.substring(s.length - 3);
    var rest = s.substring(0, s.length - 3);
    final parts = <String>[];
    while (rest.length > 2) {
      parts.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) parts.insert(0, rest);
    return '${n < 0 ? '-' : ''}${parts.join(',')},$last3';
  }

  /// Rupee input (`15,000`, `₹15000.00`) → paise, or null when not a positive amount.
  static int? parseRupees(String input) {
    final cleaned = input.replaceAll(RegExp(r'[,\s₹]'), '');
    if (cleaned.isEmpty || !RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(cleaned)) return null;
    final parts = cleaned.split('.');
    final rupees = int.parse(parts[0]);
    final paise = parts.length > 1 ? int.parse(parts[1].padRight(2, '0')) : 0;
    final total = rupees * paisePerRupee + paise;
    return total > 0 ? total : null;
  }

  static String _trim1(double v) {
    final s = ((v * 10).round() / 10).toStringAsFixed(1);
    return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
  }
}
