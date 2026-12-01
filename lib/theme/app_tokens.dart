import 'package:flutter/material.dart';
abstract final class AppColors {
  // Neutrals — one gray scale with a very slight teal tint.
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF5F7F6);
  static const Color border = Color(0xFFE1E5E4);
  static const Color textPrimary = Color(0xFF141917);
  static const Color textSecondary = Color(0xFF454E4C);
  static const Color textTertiary = Color(0xFF6B7472);

  // One accent — primary action and section labels only.
  static const Color accent = Color(0xFF14675C);
  static const Color accentPressed = Color(0xFF0E4E45);
  static const Color onAccent = Color(0xFFFFFFFF);

  // Semantic — status meaning only, never decoration.
  static const Color error = Color(0xFFB3261E);
}
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
  static const double screenPadding = 16;
}

abstract final class AppRadius {
  static const double control = 8;
  static const double container = 12;
}

abstract final class AppDimens {
  static const double icon = 24;
  static const double touchTarget = 48;
  static const double hairline = 1;
  static const double avatar = 72;
  static const double avatarInitials = 24;
}

abstract final class AppTextStyles {
  static const TextStyle caption = TextStyle(
    fontSize: 13,
    height: 1.4,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
  );

  static const TextStyle label = TextStyle(
    fontSize: 13,
    height: 1.4,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.65,
    color: AppColors.accent,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyStrong = TextStyle(
    fontSize: 16,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 20,
    height: 1.3,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static const TextStyle display = TextStyle(
    fontSize: 31,
    height: 1.2,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextTheme textTheme = TextTheme(
    displayLarge: display,
    displayMedium: display,
    displaySmall: display,
    headlineLarge: subtitle,
    headlineMedium: subtitle,
    headlineSmall: subtitle,
    titleLarge: subtitle,
    titleMedium: bodyStrong,
    titleSmall: bodyStrong,
    bodyLarge: body,
    bodyMedium: body,
    bodySmall: caption,
    labelLarge: bodyStrong,
    labelMedium: caption,
    labelSmall: caption,
  );
}
