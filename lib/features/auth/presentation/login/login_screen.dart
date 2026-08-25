import 'package:flutter/material.dart';
import 'package:sms/core/widgets/selectionbox.dart';
import 'package:sms/features/auth/presentation/login/login_form.dart';

class LoginScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 30,
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginForm(type: 'student'),
                    ),
                  );
                },
                splashColor: Colors.blueGrey,
                highlightColor: Colors.blueGrey,
                hoverColor: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                child: Selectionbox("Student", Icons.assignment, "student"),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginForm(type: 'teacher'),
                    ),
                  );
                },
                splashColor: Colors.blueGrey,
                highlightColor: Colors.blueGrey,
                hoverColor: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                child: Selectionbox(
                  "Teacher",
                  Icons.cast_for_education,
                  "teacher",
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginForm(type: 'admin'),
                    ),
                  );
                },
                splashColor: Colors.blueGrey,
                highlightColor: Colors.blueGrey,
                hoverColor: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                child: Selectionbox("Admin", Icons.person, "admin"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
