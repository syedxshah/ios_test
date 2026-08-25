import 'package:flutter/material.dart';
import 'package:sms/core/widgets/Rtext.dart';

import 'package:sms/core/widgets/custom_button.dart';
import 'package:sms/core/widgets/inputfield.dart';
import 'package:sms/features/auth/presentation/forget/forget_form.dart';
import 'package:sms/features/dashboard/presentation/student_dashboard.dart';

class LoginForm extends StatefulWidget {
  // Use final for fields inside a StatelessWidget
  final String type;

  // Correct constructor matching the class name
  const LoginForm({super.key, required this.type});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false; // ← new

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;
      setState(() => _isLoading = false);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => StudentDashboard()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20.0), // Adds breathing room on sides
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                    onPressed: () {
                      Navigator.pop(context); // Navigates back safely
                    },
                  ),
                ),

                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Rtext(widget.type, 24.0, widget.type),
                      const SizedBox(height: 24),

                      inputdata(
                        "Username *",
                        "Enter Your UserName",
                        Icons.person,
                        controller: _usernameController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Username is required";
                          }
                          if (value.length < 4) {
                            return "Must be at least 4 characters";
                          }
                          if (value.length > 20) {
                            return "Must be under 20 characters"; // range example
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      inputdata(
                        "Password *",
                        "Enter Your Password",
                        Icons.lock,
                        controller: _passwordController,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          if (value.length < 6) {
                            return "Password too short (min 6)";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.only(left: 130),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ForgetForm(),
                              ),
                            );
                          },
                          child: Rtext("forget password!", 14),
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Using your custom button widget or method
                      _isLoading
                          ? const SizedBox(
                              height: 50,
                              width: 50,
                              child: CircularProgressIndicator(strokeWidth: 3),
                            )
                          : GestureDetector(
                              onTap: _handleSubmit,
                              child: tiButton(
                                "Submit",
                                Icons.login_rounded,
                                widget.type,
                              ),
                            ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
