import 'package:flutter/material.dart';
import 'package:sms/apps/theme/%20app_colors.dart';

// ignore: non_constant_identifier_names
Widget Selectionbox(
  String Name,
  IconData image, [
  String? role, // optional: pass 'student', 'teacher', 'operator', 'owner'
  String? description,
]) {
  // Pick accent color based on role, fallback to primary navy
  final Color accentColor = role != null
      ? AppColors.roleAccent(role)
      : AppColors.primary;

  return SizedBox(
    height: 120,
    width: 220,
    child: Card(
      color: AppColors.surfaceLight, // card background
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // premium soft corners
        side: BorderSide(color: AppColors.borderLight, width: 1),
      ),
      child: Center(
        child: ListTile(
          title: Text(
            Name,
            style: TextStyle(
              color: AppColors.textPrimaryLight,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: description != null
              ? Text(
                  description,
                  style: const TextStyle(color: AppColors.textSecondary),
                )
              : null,
          leading: Icon(
            image,
            color: accentColor, // <-- role-based accent color used here
          ),
        ),
      ),
    ),
  );
}
