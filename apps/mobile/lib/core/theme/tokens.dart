import 'package:material_ui/material_ui.dart';

/// Design tokens of the Industry "blueprint" system (green theme), mirrored
/// from `apps/web/src/app/globals.css` and `packages/ui`.
abstract final class ExaColors {
  static const bg = Color(0xFFFFFFFF);
  static const surface = Color(0xFFF4FAF5);
  static const ink = Color(0xFF1B2420);

  /// `color-mix(ink 14%, transparent)` over white.
  static const divider = Color(0x241B2420);

  static const accent = Color(0xFF4F9D68);
  static const accent100 = Color(0xFFEEF8F0);
  static const accent200 = Color(0xFFD8EFDE);
  static const accent300 = Color(0xFFB6E0C1);
  static const accent400 = Color(0xFF8ECB9F);
  static const accent500 = Color(0xFF63AD7A);
  static const accent600 = Color(0xFF468C5C);
  static const accent700 = Color(0xFF336E47);
  static const accent800 = Color(0xFF234E32);
  static const accent900 = Color(0xFF17341F);

  static const neutral100 = Color(0xFFF5F5F8);
  static const neutral200 = Color(0xFFE7E7EA);
  static const neutral300 = Color(0xFFD4D4D7);
  static const neutral400 = Color(0xFFB7B7BA);
  static const neutral500 = Color(0xFF98989B);
  static const neutral600 = Color(0xFF7A7A7D);
  static const neutral700 = Color(0xFF5D5D60);
  static const neutral800 = Color(0xFF424244);
  static const neutral900 = Color(0xFF2B2B2D);

  /// Registration-mark corners: ink at 55%.
  static const corner = Color(0x8C1B2420);
}

abstract final class ExaFonts {
  static const body = 'Barlow';
  static const heading = 'BarlowCondensed';

  /// Document numbers and codes (`font-mono` on the web): the platform's
  /// monospace face (Android `monospace`, iOS Menlo/Courier).
  static const mono = 'monospace';
  static const monoFallback = <String>['Menlo', 'Courier New', 'Courier'];
}

/// 4-dp spacing scale.
abstract final class ExaSpace {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;

  /// Minimum touch target (Material / WCAG).
  static const touch = 48.0;
}

/// Layout breakpoints (logical px / dp).
abstract final class ExaBreakpoints {
  /// Below: bottom navigation, single column. At/above: navigation rail.
  static const rail = 600.0;

  /// At/above: extended rail and two-pane content.
  static const wide = 1000.0;

  /// Portal content column (the web portal uses a 480 px phone column).
  static const contentMax = 560.0;
  static const twoPaneMax = 1120.0;
}
