import 'package:flutter/material.dart';

/// ============================================================
/// APP COLORS — Premium Education SaaS Palette
/// Theme: Trust + Luxury + Premium (Navy + Gold system)
/// ============================================================
class AppColors {
  AppColors._(); // prevent instantiation

  // ------------------------------------------------------------
  // CORE BRAND COLORS
  // ------------------------------------------------------------
  static const Color primary = Color(
    0xFF1B2A4A,
  ); // Deep Indigo/Navy — trust, authority
  static const Color primaryLight = Color(
    0xFF2E4270,
  ); // lighter navy for hover/pressed states
  static const Color primaryDark = Color(
    0xFF10182B,
  ); // deepest navy — dark mode base

  static const Color secondary = Color(
    0xFFC9A961,
  ); // Deep Gold — luxury / premium accent
  static const Color secondaryLight = Color(
    0xFFDDBF83,
  ); // lighter gold for highlights
  static const Color secondaryDark = Color(
    0xFFA6813F,
  ); // darker gold for pressed states

  // ------------------------------------------------------------
  // STATUS COLORS
  // ------------------------------------------------------------
  static const Color success = Color(
    0xFF1F9D6C,
  ); // Emerald — progress, completion
  static const Color warning = Color(0xFFE0A72E); // Amber — alerts, pending
  static const Color error = Color(
    0xFFD64545,
  ); // Muted Red — errors, overdue items
  static const Color info = Color(
    0xFF4C6B8A,
  ); // Slate Blue — informational states

  // ------------------------------------------------------------
  // BACKGROUND COLORS
  // ------------------------------------------------------------
  static const Color backgroundLight = Color(
    0xFFF7F6F3,
  ); // warm off-white (light mode)
  static const Color backgroundDark = Color(
    0xFF10182B,
  ); // deep charcoal navy (dark mode)

  static const Color surfaceLight = Color(
    0xFFFFFFFF,
  ); // cards/surfaces on light mode
  static const Color surfaceDark = Color(
    0xFF1B2A4A,
  ); // cards/surfaces on dark mode

  // ------------------------------------------------------------
  // TEXT COLORS
  // ------------------------------------------------------------
  static const Color textPrimaryLight = Color(
    0xFF1B2A4A,
  ); // navy text on light bg
  static const Color textPrimaryDark = Color(
    0xFFF2F1ED,
  ); // off-white text on dark bg

  static const Color textSecondary = Color(
    0xFF6B7280,
  ); // neutral gray, both modes
  static const Color textDisabled = Color(
    0xFFA0A4AC,
  ); // disabled/placeholder text

  // ------------------------------------------------------------
  // BORDER / DIVIDER
  // ------------------------------------------------------------
  static const Color borderLight = Color(0xFFE3E1DC);
  static const Color borderDark = Color(0xFF2E4270);

  // ------------------------------------------------------------
  // ROLE-BASED ACCENT COLORS
  // Used sparingly: dashboard highlights, active states, charts
  // ------------------------------------------------------------
  static const Color studentAccent = Color(
    0xFF3FA9A0,
  ); // Soft Teal — fresh, approachable
  static const Color teacherAccent = Color(
    0xFFC16E4A,
  ); // Warm Terracotta — human, warm
  static const Color operatorAccent = Color(
    0xFF4C6B8A,
  ); // Slate Blue — precise, data-focused
  static const Color ownerAccent = Color(
    0xFFC9A961,
  ); // Deep Gold — premium, decision-maker

  /// Helper to get accent color by role name (e.g. from user model)
  static Color roleAccent(String role) {
    switch (role.toLowerCase()) {
      case 'student':
        return studentAccent;
      case 'teacher':
        return teacherAccent;
      case 'operator':
      case 'data_operator':
        return operatorAccent;
      case 'owner':
      case 'school_owner':
      case 'admin':
        return ownerAccent;
      case 'error':
        return error;
      default:
        return primary;
    }
  }

  // ------------------------------------------------------------
  // GRADIENTS (optional — for premium hero/header sections)
  // ------------------------------------------------------------
  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondaryLight, secondary, secondaryDark],
  );
}

/// ============================================================
/// ROLE ACCENT THEME EXTENSION
/// Lets you swap the "role accent" color at runtime without
/// duplicating the whole ThemeData for each role.
/// ============================================================
class RoleAccentColors extends ThemeExtension<RoleAccentColors> {
  final Color accent;

  const RoleAccentColors(this.accent);

  static const student = RoleAccentColors(AppColors.studentAccent);
  static const teacher = RoleAccentColors(AppColors.teacherAccent);
  static const operatorRole = RoleAccentColors(AppColors.operatorAccent);
  static const owner = RoleAccentColors(AppColors.ownerAccent);

  @override
  RoleAccentColors copyWith({Color? accent}) {
    return RoleAccentColors(accent ?? this.accent);
  }

  @override
  RoleAccentColors lerp(ThemeExtension<RoleAccentColors>? other, double t) {
    if (other is! RoleAccentColors) return this;
    return RoleAccentColors(Color.lerp(accent, other.accent, t)!);
  }
}
