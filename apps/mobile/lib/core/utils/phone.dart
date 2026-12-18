/// Mirrors `normalizePhone` in `@exatech/domain` (E.164; Indian mobiles get +91).
String? normalizePhone(String? input) {
  if (input == null) return null;
  final raw = input.trim();
  if (raw.isEmpty) return null;
  final digits = raw.replaceAll(RegExp(r'\D'), '');
  bool isIndianMobile(String ten) => RegExp(r'^[6-9]\d{9}$').hasMatch(ten);
  if (raw.startsWith('+')) {
    if (digits.startsWith('91')) return isIndianMobile(digits.substring(2)) ? '+$digits' : null;
    return digits.length >= 8 && digits.length <= 15 ? '+$digits' : null;
  }
  var local = digits;
  if (local.length == 12 && local.startsWith('91')) local = local.substring(2);
  if (local.length == 11 && local.startsWith('0')) local = local.substring(1);
  return isIndianMobile(local) ? '+91$local' : null;
}
