import 'package:flutter/material.dart';
import 'package:sms/apps/theme/%20app_colors.dart';

final List<String> role = ["student", "admin", "teacher"];

// A clean helper function to get the right color safely
Color _getColor(String r) {
  if (r == role[0]) {
    return AppColors.studentAccent;
  } else if (r == role[2]) {
    // Fixed: role[2] is teacher
    return AppColors.teacherAccent;
  } else if (r == role[1]) {
    return AppColors.ownerAccent; // Default for admin or owner
  } else {
    return AppColors.operatorAccent;
  }
}

Widget Rtext(String name, [double? size = 16, String? rol = "other"]) {
  final Color c = _getColor(rol!);
  return RichText(
    text: role.contains(name)
        ? TextSpan(
            text: "${name.toUpperCase()} LOGIN",
            style: TextStyle(fontSize: size, color: c),
          )
        : TextSpan(
            text: name.toLowerCase(),
            style: TextStyle(
              fontSize: size,
              color: AppColors.operatorAccent,
              fontWeight: FontWeight(600),
            ),
          ),
  );
}
