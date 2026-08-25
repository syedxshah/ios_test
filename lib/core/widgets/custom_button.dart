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

Widget tButton(String name, String r, {VoidCallback? onPressed}) {
  final Color c = _getColor(r); // Safely scoped inside this widget only
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(fixedSize: const Size(200, 50)),
    child: Text(name, style: TextStyle(color: c, fontSize: 16)),
  );
}

Widget iButton(IconData icon, String r, {VoidCallback? onPressed}) {
  final Color c = _getColor(r);
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(fixedSize: const Size(200, 50)),
    child: Icon(icon, color: c),
  );
}

Widget tiButton(
  String name,
  IconData icon,
  String r, {
  VoidCallback? onPressed,
}) {
  final Color c = _getColor(r);
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(fixedSize: const Size(200, 50)),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          name,
          style: TextStyle(color: AppColors.primaryLight, fontSize: 16),
        ),
        const SizedBox(
          width: 10,
        ), // Safe spacing alternative for standard columns/rows
        Icon(icon, color: c),
      ],
    ),
  );
}
