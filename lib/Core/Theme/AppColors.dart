import 'package:flutter/material.dart';


class AppColors {

  static const Color primaryBrown = Color(0xFF000000); 
  static const Color primaryOrange = Color(0xFFD4AF37); 
  static const Color accentBrown = Color(0xFF1C1C1C); 

  static const Color darkBg = Color(0xFF000000); 
  static const Color cardBg = Color(0xFF1C1C1C); 

  static const Color textWhite = Color(0xFFFFFFFF); 
  static const Color textGrey = Color(0xFF9CA3AF); 
  static const Color textBlack = Color(0xFF000000); 
  static const Color textGold = Color(0xFFD4AF37); 

  static const Color success = Color(0xFF10B981); 
  static const Color error = Color(0xFFEF4444); 
  static const Color warning = Color(0xFFF59E0B); 
  static const Color info = Color(0xFF3B82F6); 

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF000000), Color(0xFF1C1C1C)], 
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1C1C1C), Color(0xFF2A2A2A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient buttonGradient = LinearGradient(
    colors: [Color(0xFFD4AF37), Color(0xFFC5A028)], 
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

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
