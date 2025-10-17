// /lib/src/core/themes/app_colors.dart

import 'package:flutter/material.dart';

// --- Colores Base y Degradados ---
class AppColors {

  static const Color primary = Color(0xFF673AB7);
  static const Color accent = Color(0xFF7C4DFF);
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF121212);

  static const Color gradientStart = Color(0xFF8EC5FC); // Azul claro
  static const Color gradientEnd = Color(0xFFE0C3FC);   // Púrpura claro
  static const Color gradientStartDark = Color(0xFF283E51); // Azul oscuro
  static const Color gradientEndDark = Color(0xFF0A2342);   // Azul muy oscuro
}


class AppGradients {
  static const LinearGradient bluePurpleGradient = LinearGradient(
    colors: [
      AppColors.gradientStart,
      AppColors.gradientEnd,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 1.0],
  );

  static const LinearGradient darkBlueGradient = LinearGradient(
    colors: [
      AppColors.gradientStartDark,
      AppColors.gradientEndDark,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 1.0],
  );
}