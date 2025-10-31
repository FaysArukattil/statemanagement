import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Logincontroller with ChangeNotifier {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool obscurePassword = true;

  void toggleobscure() {
    obscurePassword = !obscurePassword;
  }

  bool login() {
    if (formKey.currentState!.validate()) {
      return true;
    } else {
      return false;
    }
  }
}
