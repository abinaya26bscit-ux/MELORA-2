import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const String displayFontFamily = 'serif';

  static TextTheme _buildTextTheme(Color primary, Color muted) {
    return TextTheme(
      displaySmall: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        color: primary,
        height: 1.15,
      ),
      headlineMedium: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 26,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
        color: primary,
        height: 1.2,
      ),
      headlineSmall: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 21,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
        color: primary,
        height: 1.25,
      ),
      titleLarge: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w700,
        color: primary,
        letterSpacing: 0.1,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primary,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: primary,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        height: 1.5,
        color: primary,
      ),
      bodyMedium: TextStyle(
        fontSize: 13.5,
        height: 1.45,
        color: muted,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        height: 1.35,
        color: muted,
      ),
      labelLarge: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        color: primary,
      ),
      labelSmall: TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.1,
        color: muted,
      ),
    );
  }

  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.purpleRoyal,
      onPrimary: AppColors.cream,
      primaryContainer: AppColors.purpleLavender,
      onPrimaryContainer: AppColors.purpleDeep,
      secondary: AppColors.gold,
      onSecondary: AppColors.purpleDeep,
      secondaryContainer: AppColors.goldSoft,
      onSecondaryContainer: Color(0xFF4A3504),
      tertiary: AppColors.rosePlum,
      onTertiary: Colors.white,
      tertiaryContainer: Color(0xFFF6D9E6),
      onTertiaryContainer: Color(0xFF4D1530),
      error: Color(0xFFB3261E),
      onError: Colors.white,
      surface: AppColors.creamCard,
      onSurface: AppColors.inkLight,
      onSurfaceVariant: AppColors.inkMutedLight,
      surfaceContainerHighest: AppColors.creamParchment,
      outline: AppColors.creamOutline,
      outlineVariant: Color(0xFFECE1CE),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.cream,
      textTheme: _buildTextTheme(AppColors.inkLight, AppColors.inkMutedLight),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.cream,
        foregroundColor: AppColors.inkLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: displayFontFamily,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.purpleDeep,
          letterSpacing: 0.3,
        ),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.creamCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(22)),
          side: BorderSide(color: AppColors.creamOutline, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.creamCard,
        elevation: 0,
        height: 70,
        indicatorColor: AppColors.purpleLavender,
        surfaceTintColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.purpleRoyal, size: 24);
          }
          return const IconThemeData(color: AppColors.inkMutedLight, size: 23);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.purpleRoyal,
            );
          }
          return const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: AppColors.inkMutedLight,
          );
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.creamParchment,
        selectedColor: AppColors.purpleRoyal,
        labelStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: AppColors.purpleDeep,
        ),
        secondaryLabelStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: AppColors.cream,
        ),
        side: const BorderSide(color: AppColors.creamOutline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.purpleRoyal,
          foregroundColor: AppColors.cream,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.purpleRoyal,
          side: const BorderSide(color: AppColors.gold, width: 1.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.creamCard,
        hintStyle: const TextStyle(color: AppColors.inkMutedLight, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.creamOutline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.creamOutline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.gold, width: 1.6),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.creamOutline,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.purpleDeep,
        contentTextStyle: const TextStyle(color: AppColors.cream, fontWeight: FontWeight.w500),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.purpleAmethyst,
      onPrimary: AppColors.purpleDeep,
      primaryContainer: Color(0xFF422161),
      onPrimaryContainer: AppColors.cream,
      secondary: AppColors.goldBright,
      onSecondary: AppColors.purpleDeep,
      secondaryContainer: Color(0xFF4A3711),
      onSecondaryContainer: AppColors.goldSoft,
      tertiary: Color(0xFFE58EB4),
      onTertiary: Color(0xFF3E0F25),
      tertiaryContainer: Color(0xFF5A203B),
      onTertiaryContainer: Color(0xFFFFD8E8),
      error: Color(0xFFF2B8B5),
      onError: Color(0xFF601410),
      surface: AppColors.purpleVelvet,
      onSurface: AppColors.inkDark,
      onSurfaceVariant: AppColors.inkMutedDark,
      surfaceContainerHighest: AppColors.purpleSurfaceDark,
      outline: AppColors.goldHairlineDark,
      outlineVariant: Color(0xFF382350),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.purpleMidnight,
      textTheme: _buildTextTheme(AppColors.inkDark, AppColors.inkMutedDark),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.purpleMidnight,
        foregroundColor: AppColors.inkDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: displayFontFamily,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.goldBright,
          letterSpacing: 0.3,
        ),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.purpleVelvet,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(22)),
          side: BorderSide(color: AppColors.goldHairlineDark, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Color(0xFF1D0E2D),
        elevation: 0,
        height: 70,
        indicatorColor: Color(0xFF432362),
        surfaceTintColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.goldBright, size: 24);
          }
          return const IconThemeData(color: AppColors.inkMutedDark, size: 23);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.goldBright,
            );
          }
          return const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: AppColors.inkMutedDark,
          );
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.purpleSurfaceDark,
        selectedColor: AppColors.goldBright,
        labelStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: AppColors.cream,
        ),
        secondaryLabelStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: AppColors.purpleDeep,
        ),
        side: const BorderSide(color: AppColors.goldHairlineDark),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.goldBright,
          foregroundColor: AppColors.purpleDeep,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.goldBright,
          side: const BorderSide(color: AppColors.goldBright, width: 1.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.purpleVelvet,
        hintStyle: const TextStyle(color: AppColors.inkMutedDark, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.goldHairlineDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.goldHairlineDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.goldBright, width: 1.6),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.goldHairlineDark,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.goldBright,
        contentTextStyle: const TextStyle(color: AppColors.purpleDeep, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
