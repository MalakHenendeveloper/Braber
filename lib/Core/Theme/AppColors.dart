import 'package:flutter/material.dart';

/// مجموعة شاملة من الألوان المستخدمة في التطبيق
/// تم تصميمها بعناية لتوفير تجربة بصرية جذابة ومتناسقة
/// Theme: Luxury Gold (Premium & VIP) 👑✨
/// Background: Deep Black
class AppColors {
  // Primary Colors - الألوان الأساسية
  static const Color primaryBrown = Color(0xFF000000); // Pure Black Bg
  static const Color primaryOrange = Color(0xFFD4AF37); // Metallic Gold
  static const Color accentBrown = Color(0xFF1C1C1C); // Dark Grey (Card Bg)

  // Background Colors
  static const Color darkBg = Color(0xFF000000); // Pure Black
  static const Color cardBg = Color(0xFF1C1C1C); // Dark Grey Cards

  // Text Colors
  static const Color textWhite = Color(0xFFFFFFFF); // Pure White
  static const Color textGrey = Color(0xFF9CA3AF); // Grey 400
  static const Color textBlack = Color(0xFF000000); // Pure Black
  static const Color textGold = Color(0xFFD4AF37); // Gold Text

  // Status Colors
  static const Color success = Color(0xFF10B981); // Emerald
  static const Color error = Color(0xFFEF4444); // Red
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color info = Color(0xFF3B82F6); // Blue

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF000000), Color(0xFF1C1C1C)], // Black to Dark Grey
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Card Gradient: Dark Grey to Black
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1C1C1C), Color(0xFF2A2A2A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Button Gradient: Gold Gradient
  static const LinearGradient buttonGradient = LinearGradient(
    colors: [Color(0xFFD4AF37), Color(0xFFC5A028)], // Gold to Darker Gold
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // Shimmer Gradient (Dark Gold)
  static const LinearGradient shimmerGradient = LinearGradient(
    colors: [
      Color(0xFF1C1C1C),
      Color(0xFF2A2A2A),
      Color(0xFF1C1C1C),
    ],
    stops: [0.1, 0.3, 0.4],
    begin: Alignment(-1.0, -0.3),
    end: Alignment(1.0, 0.3),
  );
}
