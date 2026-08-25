import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sms/apps/theme/%20app_colors.dart';

Widget inputdata(
  String name,
  String hint,
  IconData icons, {
  TextEditingController? controller,
  String? Function(String?)? validator,
  TextInputType keyboardType = TextInputType.text,
  bool obscureText = false,
  int max = 255,
  List<TextInputFormatter>? inputFormatters, // Added this line
}) {
  return Center(
    child: SizedBox(
      width: 250,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        validator: validator,
        maxLength: max,
        inputFormatters: inputFormatters, // Added this line
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(
              color: AppColors.borderDark,
              width: 1.0,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(
              color: AppColors.operatorAccent,
              width: 2.0,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: const BorderSide(color: Colors.red, width: 1.0),
          ),
          suffixIcon: Icon(icons),
          label: Text(name),
          hintText: hint, // Changed from hint: Text(hint) to match standard Flutter APIs
        ),
      ),
    ),
  );
}
