import 'package:flutter/material.dart';
import 'package:statemanagement/controllers/productcontroller.dart';
import 'package:statemanagement/models/user.dart';
import 'package:statemanagement/service/apiservice.dart';

class Logincontroller with ChangeNotifier {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool obscurePassword = true;
  Apiservice apiService = Apiservice();
  User? user;

  void toggleobscure() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  Future<bool> login(
    BuildContext context,
    ProductController productController,
  ) async {
    if (formKey.currentState!.validate()) {
      user = await apiService.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      notifyListeners();

      if (user != null) {
        productController.fetchdata(user!.access!);
        passwordController.clear();
        emailController.clear();
        return true;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }
}
