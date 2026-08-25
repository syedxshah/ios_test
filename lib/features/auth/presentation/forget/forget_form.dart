import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sms/core/widgets/custom_button.dart';
import 'package:sms/core/widgets/inputfield.dart';

class ForgetForm extends StatefulWidget {
  // FIXED: Changed invalid 'const new({super.key});' constructor to proper class name
  const ForgetForm({super.key});

  @override
  State<ForgetForm> createState() => _ForgetFormState();
}

class _ForgetFormState extends State<ForgetForm> {
  final _numcontroller = TextEditingController();
  final _passwordController = TextEditingController();
  final _formcontroller = GlobalKey<FormState>();

  bool _issubmit = false;

  @override
  void dispose() {
    _numcontroller.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    // FIXED: Cleaned up conditional logic for state switching on validation success
    if (_formcontroller.currentState!.validate()) {
      if (!_issubmit) {
        setState(() => _issubmit = true);
        _numcontroller.clear();
      } else {
        // Here you would typically trigger your backend API to reset the password
        setState(() => _issubmit = false);
        _passwordController.clear();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          // Added padding around content to keep back button safely inside margins
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Form(
              key: _formcontroller,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        !_issubmit
                            ? inputdata(
                                "CNIC/B-Form No.",
                                "XXXXX-XXXXXXX-X",
                                Icons.numbers,
                                max: 15,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  CnicFormatter(),
                                ],
                                keyboardType: TextInputType.number,
                                controller: _numcontroller,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Number Is Required";
                                  }
                                  if (value.length < 15) {
                                    return "Must be at least 13 digits";
                                  }
                                  return null;
                                },
                              )
                            : inputdata(
                                "New Password",
                                "Enter Password Here",
                                Icons.password,
                                obscureText: true,
                                max: 20,
                                controller: _passwordController,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Password is Required!";
                                  }
                                  if (value.length < 4) {
                                    return "Must be at least 4 characters";
                                  }
                                  return null;
                                },
                              ),
                        const SizedBox(height: 30),
                        GestureDetector(
                          onTap: _handleSubmit,
                          // FIXED: Assuming you meant tiButton or your custom_button instance widget
                          child: !_issubmit
                              ? tiButton(
                                  "Forget",
                                  Icons.lock_person,
                                  "operations",
                                )
                              : tiButton(
                                  "Enter",
                                  Icons.done_outline_rounded,
                                  "operations",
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
      ),
    );
  }
}

class CnicFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll('-', '');
    final buffer = StringBuffer();

    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      if (i == 4 && text.length > 5) {
        buffer.write('-');
      }
      if (i == 11 && text.length > 12) {
        buffer.write('-');
      }
    }

    final string = buffer.toString();
    return newValue.copyWith(
      text: string,
      selection: TextSelection.collapsed(offset: string.length),
    );
  }
}
