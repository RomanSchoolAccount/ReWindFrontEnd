
import 'package:flutter/material.dart';

abstract class AppColors {
  static const background = Color(0xFF0B0E14);
  static const surface = Color(0xFF151A22);
  static const field = Color(0xFF252E3D);
  static const outline = Color(0xFF687C9D);
  static const accent = Color(0xFF56CCF2);
  static const accentDark = Color(0xFF2F80ED);
  static const mutedText = Color(0xFFB0BAC9);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const bookmarkStart = Color(0xFF55CAF1);
  static const bookmarkEnd = Color(0xFF2F81EC);
}

const accentGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    AppColors.accent,
    AppColors.accentDark,
  ],
);

const bookmarkGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    AppColors.bookmarkStart,
    AppColors.bookmarkEnd,
  ],
);
