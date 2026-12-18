import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

/// Material theme dressed as the blueprint system: square corners, thin
/// dividers, condensed headings, accent green, ink for attention (never red).
abstract final class AppTheme {
  static ThemeData light() {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: ExaColors.accent,
      onPrimary: Colors.white,
      primaryContainer: ExaColors.accent100,
      onPrimaryContainer: ExaColors.accent900,
      secondary: ExaColors.ink,
      onSecondary: Colors.white,
      secondaryContainer: ExaColors.accent200,
      onSecondaryContainer: ExaColors.accent900,
      tertiary: ExaColors.accent700,
      onTertiary: Colors.white,
      // The design never uses red: "attention" and errors are ink.
      error: ExaColors.ink,
      onError: Colors.white,
      errorContainer: ExaColors.neutral100,
      onErrorContainer: ExaColors.ink,
      surface: ExaColors.bg,
      onSurface: ExaColors.ink,
      onSurfaceVariant: ExaColors.neutral700,
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: ExaColors.surface,
      surfaceContainer: ExaColors.surface,
      surfaceContainerHigh: ExaColors.accent100,
      surfaceContainerHighest: ExaColors.accent100,
      outline: ExaColors.divider,
      outlineVariant: ExaColors.divider,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: ExaColors.ink,
      onInverseSurface: Colors.white,
      inversePrimary: ExaColors.accent300,
    );

    const square = RoundedRectangleBorder();
    const side = BorderSide(color: ExaColors.divider);
    final text = _textTheme();

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: ExaColors.bg,
      fontFamily: ExaFonts.body,
      textTheme: text,
      splashFactory: InkRipple.splashFactory,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      dividerTheme: const DividerThemeData(color: ExaColors.divider, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: ExaColors.bg,
        foregroundColor: ExaColors.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        shape: const Border(bottom: side),
        titleTextStyle: text.titleLarge,
      ),
      cardTheme: const CardThemeData(shape: RoundedRectangleBorder(side: side), elevation: 0, margin: EdgeInsets.zero, color: Colors.white),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: square,
          minimumSize: const Size(64, ExaSpace.touch),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          textStyle: const TextStyle(fontFamily: ExaFonts.heading, fontWeight: FontWeight.w600, fontSize: 15),
          backgroundColor: ExaColors.accent,
          foregroundColor: Colors.white,
          disabledBackgroundColor: ExaColors.accent.withValues(alpha: 0.45),
          disabledForegroundColor: Colors.white,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: square,
          minimumSize: const Size(64, ExaSpace.touch),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          side: side,
          foregroundColor: ExaColors.ink,
          textStyle: const TextStyle(fontFamily: ExaFonts.heading, fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: square,
          minimumSize: const Size(48, ExaSpace.touch),
          foregroundColor: ExaColors.accent700,
          textStyle: const TextStyle(fontFamily: ExaFonts.heading, fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(style: IconButton.styleFrom(shape: square, minimumSize: const Size.square(ExaSpace.touch))),
      inputDecorationTheme: const InputDecorationTheme(
        isDense: false,
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: side),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: side),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide(color: ExaColors.accent, width: 2)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide(color: ExaColors.ink)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide(color: ExaColors.ink, width: 2)),
        labelStyle: TextStyle(color: ExaColors.neutral700, fontSize: 13),
        floatingLabelStyle: TextStyle(color: ExaColors.accent700),
        errorStyle: TextStyle(color: ExaColors.ink, fontWeight: FontWeight.w500),
        errorMaxLines: 3,
      ),
      dialogTheme: const DialogThemeData(shape: RoundedRectangleBorder(side: side), backgroundColor: Colors.white, surfaceTintColor: Colors.transparent),
      bottomSheetTheme: const BottomSheetThemeData(shape: Border(top: side), backgroundColor: Colors.white, surfaceTintColor: Colors.transparent, showDragHandle: true),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ExaColors.ink,
        contentTextStyle: text.bodyMedium?.copyWith(color: Colors.white),
        shape: square,
        actionTextColor: ExaColors.accent300,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: ExaColors.bg,
        indicatorColor: ExaColors.accent100,
        indicatorShape: square,
        selectedIconTheme: const IconThemeData(color: ExaColors.accent700),
        unselectedIconTheme: const IconThemeData(color: ExaColors.neutral700),
        selectedLabelTextStyle: text.labelMedium?.copyWith(color: ExaColors.accent800, fontWeight: FontWeight.w600),
        unselectedLabelTextStyle: text.labelMedium?.copyWith(color: ExaColors.neutral700),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: ExaColors.accent, linearTrackColor: ExaColors.accent100, circularTrackColor: ExaColors.accent100),
      chipTheme: const ChipThemeData(shape: RoundedRectangleBorder(side: side)),
      radioTheme: RadioThemeData(fillColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? ExaColors.accent : ExaColors.neutral600)),
    );
  }

  static TextTheme _textTheme() {
    const heading = TextStyle(fontFamily: ExaFonts.heading, fontWeight: FontWeight.w600, height: 1.12, letterSpacing: -0.2, color: ExaColors.ink);
    const body = TextStyle(fontFamily: ExaFonts.body, height: 1.45, color: ExaColors.ink);
    return TextTheme(
      displaySmall: heading.copyWith(fontSize: 36),
      headlineLarge: heading.copyWith(fontSize: 32),
      headlineMedium: heading.copyWith(fontSize: 28),
      headlineSmall: heading.copyWith(fontSize: 24),
      titleLarge: heading.copyWith(fontSize: 20),
      titleMedium: heading.copyWith(fontSize: 17),
      titleSmall: heading.copyWith(fontSize: 15),
      bodyLarge: body.copyWith(fontSize: 15),
      bodyMedium: body.copyWith(fontSize: 14),
      bodySmall: body.copyWith(fontSize: 12, color: ExaColors.neutral600),
      labelLarge: body.copyWith(fontSize: 14, fontWeight: FontWeight.w500),
      labelMedium: body.copyWith(fontSize: 12, fontWeight: FontWeight.w500),
      labelSmall: body.copyWith(fontSize: 11, letterSpacing: 0.2),
    );
  }
}
