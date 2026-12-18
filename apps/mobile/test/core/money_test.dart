import 'package:exatech_portal/core/utils/money.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Money.formatInr', () {
    test('Indian grouping in whole rupees', () {
      expect(Money.formatInr(0), '₹0');
      expect(Money.formatInr(50000), '₹500');
      expect(Money.formatInr(1500000), '₹15,000');
      expect(Money.formatInr(12345600), '₹1,23,456');
      expect(Money.formatInr(123456789000), '₹1,23,45,67,890');
    });

    test('rounds half up to whole rupees', () {
      expect(Money.formatInr(149), '₹1');
      expect(Money.formatInr(150), '₹2');
    });

    test('negative amounts use a minus sign before the rupee', () {
      expect(Money.formatInr(-50000), '−₹500');
    });

    test('exact keeps paise when present', () {
      expect(Money.formatInr(123450, exact: true), '₹1,234.50');
      expect(Money.formatInr(123400, exact: true), '₹1,234');
    });
  });

  test('formatInrCompact', () {
    expect(Money.formatInrCompact(6800000), '₹68,000');
    expect(Money.formatInrCompact(486000000), '₹48.6L');
    expect(Money.formatInrCompact(2400000000), '₹2.4Cr');
    expect(Money.formatInrCompact(1000000000), '₹1Cr');
  });

  test('groupIndian', () {
    expect(Money.groupIndian(999), '999');
    expect(Money.groupIndian(1000), '1,000');
    expect(Money.groupIndian(100000), '1,00,000');
    expect(Money.groupIndian(-1234567), '-12,34,567');
  });

  test('parseRupees', () {
    expect(Money.parseRupees('15,000'), 1500000);
    expect(Money.parseRupees('₹ 15000.5'), 1500050);
    expect(Money.parseRupees('0'), isNull);
    expect(Money.parseRupees('12.345'), isNull);
    expect(Money.parseRupees('abc'), isNull);
    expect(Money.parseRupees(''), isNull);
  });
}
