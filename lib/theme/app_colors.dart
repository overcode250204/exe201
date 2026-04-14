import 'package:flutter/material.dart';

class AppColors {
  // Background
  static const Color bg = Color(0xFFF7F0FF);

  // Lavender scale
  static const Color lav1 = Color(0xFFF3E8FF);
  static const Color lav2 = Color(0xFFE9D5FF);
  static const Color lav3 = Color(0xFFD8B4FE);
  static const Color lavAcc = Color(0xFFC084FC);
  static const Color lavDark = Color(0xFFA855F7);

  // Pink scale
  static const Color pink0 = Color(0xFFFFF0F8);
  static const Color pink1 = Color(0xFFFCE7F3);
  static const Color pink2 = Color(0xFFFECDD3);
  static const Color pinkAcc = Color(0xFFFDA4AF);
  static const Color pinkDark = Color(0xFFFB7185);

  // Text
  static const Color textDark = Color(0xFF2D1B4E);
  static const Color textMid = Color(0xFF6B5B7B);
  static const Color textLight = Color(0xFFA99AB8);

  // Status
  static const Color star = Color(0xFFF59E0B);
  static const Color online = Color(0xFF4ADE80);
  static const Color verified = Color(0xFF16A34A);
  static const Color verifiedBg = Color(0xFFDCFCE7);
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerBg = Color(0xFFFEF2F2);

  // Dark theme (sidebar/header)
  static const Color dark = Color(0xFF1A0A2E);
  static const Color dark2 = Color(0xFF2D1048);

  static const Color white = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE9D5FF);

  // Gradients
  static const LinearGradient grad = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFC084FC), Color(0xFFFB7185)],
  );

  static const LinearGradient gradR = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFB7185), Color(0xFFC084FC)],
  );

  static const LinearGradient gradBar = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFD8B4FE), Color(0xFFE9D5FF)],
  );

  // Shadow
  static List<BoxShadow> shadow = [
    BoxShadow(
      color: const Color(0xFFA855F7).withOpacity(0.09),
      blurRadius: 24,
      offset: const Offset(0, 4),
    )
  ];

  static List<BoxShadow> shadowHov = [
    BoxShadow(
      color: const Color(0xFFA855F7).withOpacity(0.18),
      blurRadius: 40,
      offset: const Offset(0, 12),
    )
  ];
}
