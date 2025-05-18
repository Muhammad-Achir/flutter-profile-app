import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_chat_app/app/data/models/auth/auth_model.dart';
import 'package:flutter_chat_app/app/data/providers/auth_provider.dart';
import 'package:flutter_chat_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class AuthRegisterController extends GetxController {
  final AuthProvider _provider = AuthProvider();

  final emailController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var obscurePassword = true.obs;
  var obscureConfirmPassword = true.obs;

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  bool get passwordsMatch =>
      passwordController.text == confirmPasswordController.text;

  Future<void> register() async {
    try {
      if (!passwordsMatch) {
        Get.snackbar("Error", "Passwords do not match");
        return;
      }

      final auth = AuthModel(
        email: emailController.text,
        username: usernameController.text,
        password: passwordController.text,
      );

      final response = await _provider.register(auth);

      if (response.isOk) {
        Get.snackbar(
          "Success",
          response.body['message'],
          colorText: Colors.white,
        );
        Get.offAllNamed(Routes.AUTH_LOGIN);
      } else {
        Get.snackbar(
          "Error",
          response.body['message'][0] ?? 'Register Failed',
          colorText: Colors.red,
        );
      }
    } catch (e) {
      print('Unexpected error: $e');
      Get.snackbar("Error", "unexpected error", colorText: Colors.red);
    }
  }
}
