import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const darkGreen = Color(0xFF14532D);
  static const forestGreen = Color(0xFF1B6B3A);
  static const leafGreen = Color(0xFF2E8B57);
  static const paleGreen = Color(0xFFE8F3EA);
  static const lightBackground = Color(0xFFF5F8F4);
  static const white = Color(0xFFFFFFFF);
  static const ink = Color(0xFF16241B);
  static const mutedInk = Color(0xFF4B5E51);
  static const darkBackground = Color(0xFF0E1B14);
  static const darkCard = Color(0xFF18291F);
}

abstract final class AppTheme {
  static ThemeData get light => _build(
        brightness: Brightness.light,
        background: AppColors.lightBackground,
        surface: AppColors.white,
        ink: AppColors.ink,
      );

  static ThemeData get dark => _build(
        brightness: Brightness.dark,
        background: AppColors.darkBackground,
        surface: AppColors.darkCard,
        ink: AppColors.white,
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color ink,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.darkGreen,
      brightness: brightness,
    ).copyWith(
      primary: brightness == Brightness.light ? AppColors.darkGreen : AppColors.paleGreen,
      onPrimary: brightness == Brightness.light ? AppColors.white : AppColors.darkGreen,
      primaryContainer: brightness == Brightness.light ? AppColors.paleGreen : AppColors.forestGreen,
      onPrimaryContainer: brightness == Brightness.light ? AppColors.darkGreen : AppColors.white,
      secondary: AppColors.leafGreen,
      surface: surface,
      onSurface: ink,
      surfaceContainerLow: surface,
    );

    final baseText = Typography.material2021().black;
    final textTheme = baseText.copyWith(
      displaySmall: baseText.displaySmall?.copyWith(fontWeight: FontWeight.w700, height: 1.2),
      headlineSmall: baseText.headlineSmall?.copyWith(fontWeight: FontWeight.w700, height: 1.25),
      titleLarge: baseText.titleLarge?.copyWith(fontWeight: FontWeight.w700, height: 1.3),
      titleMedium: baseText.titleMedium?.copyWith(fontWeight: FontWeight.w600, height: 1.35),
      bodyLarge: baseText.bodyLarge?.copyWith(fontSize: 16, height: 1.5),
      bodyMedium: baseText.bodyMedium?.copyWith(fontSize: 14, height: 1.5),
      labelLarge: baseText.labelLarge?.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
      labelMedium: baseText.labelMedium?.copyWith(fontSize: 13, fontWeight: FontWeight.w600),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(color: ink),
        toolbarHeight: 68,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: TextStyle(color: scheme.onSurfaceVariant, fontSize: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size.fromHeight(54),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          minimumSize: const Size.fromHeight(52),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          side: BorderSide(color: scheme.primary.withValues(alpha: 0.45)),
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        labelStyle: textTheme.labelMedium,
      ),
      navigationBarTheme: NavigationBarThemeData(
        elevation: 0,
        height: 78,
        backgroundColor: surface,
        indicatorColor: scheme.primaryContainer,
        iconTheme: WidgetStateProperty.resolveWith((states) => IconThemeData(
              size: 24,
              color: states.contains(WidgetState.selected) ? scheme.primary : scheme.onSurfaceVariant,
            )),
        indicatorShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        labelTextStyle: WidgetStateProperty.resolveWith((states) => textTheme.labelMedium?.copyWith(
              color: states.contains(WidgetState.selected) ? scheme.primary : scheme.onSurfaceVariant,
              fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
            )),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant),
    );
  }
}
