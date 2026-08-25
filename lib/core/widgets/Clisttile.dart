import 'package:flutter/material.dart';
import 'package:sms/apps/theme/%20app_colors.dart';
// ignore: unused_import
import 'package:flutter_lucide/flutter_lucide.dart';

Widget CListTile(
  String name,
  IconData icon, {
  Function? fn,
  String? role = "other",
}) {
  Color c = AppColors.roleAccent(role!);

  return ListTile(
    leading: Icon(icon, color: c),
    title: Text(name, style: TextStyle(color: c)),
    onTap: () => fn?.call(),
  );
}
