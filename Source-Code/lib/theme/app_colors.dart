import 'package:material_ui/material_ui.dart';

/// Brand palette for MELORA — Royal Purple, Warm Cream & Antique Gold.
abstract final class AppColors {
  // Royal Purples
  static const Color purpleDeep = Color(0xFF2B1042);
  static const Color purpleMidnight = Color(0xFF160B21);
  static const Color purpleRoyal = Color(0xFF4A1E6B);
  static const Color purplePrimaryLight = Color(0xFF5A2782);
  static const Color purpleVelvet = Color(0xFF221233);
  static const Color purpleSurfaceDark = Color(0xFF2F1A45);
  static const Color purpleLavender = Color(0xFFE8D8F5);
  static const Color purpleMist = Color(0xFFF3EAF9);
  static const Color purpleAmethyst = Color(0xFFD5B5F5);

  // Warm Creams
  static const Color cream = Color(0xFFFBF6EE);
  static const Color creamCard = Color(0xFFFFFDF9);
  static const Color creamParchment = Color(0xFFF3E9D8);
  static const Color creamOutline = Color(0xFFE2D4BC);

  // Temple & Burnished Golds
  static const Color gold = Color(0xFFC99A2E);
  static const Color goldBright = Color(0xFFE6BE5C);
  static const Color goldSoft = Color(0xFFF7E9C4);
  static const Color goldDeep = Color(0xFF9A7116);
  static const Color goldHairlineDark = Color(0xFF4B3266);

  // Cultural Accents
  static const Color rosePlum = Color(0xFF8E3B63);
  static const Color marigold = Color(0xFFD97D2E);
  static const Color peacockTeal = Color(0xFF236E73);
  static const Color indigo = Color(0xFF313572);
  static const Color terracotta = Color(0xFFA64B3C);

  // Ink / Text
  static const Color inkLight = Color(0xFF241430);
  static const Color inkMutedLight = Color(0xFF6B587A);
  static const Color inkDark = Color(0xFFFBF6EE);
  static const Color inkMutedDark = Color(0xFFC9B9D8);

  // Hero Gradients
  static const LinearGradient royalHeroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF240C38),
      Color(0xFF4A1E6B),
      Color(0xFF6D2E8A),
    ],
  );

  static const LinearGradient goldAccentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFF0CB6B),
      Color(0xFFC99A2E),
      Color(0xFFAA7C1C),
    ],
  );

  static const LinearGradient creamBannerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFFDF8),
      Color(0xFFF4E8D4),
    ],
  );

  static const LinearGradient darkCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF2E1745),
      Color(0xFF1E0E2F),
    ],
  );
}
