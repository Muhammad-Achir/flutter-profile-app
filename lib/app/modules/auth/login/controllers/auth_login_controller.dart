import 'package:flutter/material.dart';
import 'package:flutter_chat_app/app/data/models/auth/auth_model.dart';
import 'package:flutter_chat_app/app/data/providers/auth_provider.dart';
import 'package:flutter_chat_app/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthLoginController extends GetxController {
  final AuthProvider _provider = AuthProvider();
  final storage = GetStorage();

  final emailController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  var obscureText = true.obs;

  void togglePasswordVisibility() {
    obscureText.value = !obscureText.value;
  }

  Future<void> login() async {
    try {
      final auth = AuthModel(
        email: emailController.text,
        username: usernameController.text,
        password: passwordController.text,
      );
      final response = await _provider.login(auth);

      if (response.isOk) {
        final token = response.body['access_token'];
        if (token != null && token.isNotEmpty) {
          await storage.write('token', token);
          print('Login berhasil, token: $token');
          Get.toNamed(Routes.PROFILE_SHOW);
          return;
        }
      }
      Get.snackbar(
        "Error",
        response.body['message'] is String
            ? response.body['message'] ?? 'Login as Guest?'
            : (response.body['message'] is List &&
                response.body['message'].isNotEmpty)
            ? response.body['message'][0] ?? 'Login as Guest?'
            : 'Login as Guest?',
        colorText: Colors.white,
        backgroundColor: Colors.red,
        snackPosition: SnackPosition.BOTTOM,
        mainButton: TextButton(
          onPressed: () {
            storage.write('token', 'guest');
            Get.toNamed(Routes.PROFILE_SHOW);
          },
          child: Text("Guest", style: TextStyle(color: Colors.white)),
        ),
      );
    } catch (e) {
      print('Unexpected error when login: $e');
      Get.snackbar(
        'Error',
        'Failed to Login',
        colorText: Colors.white,
        backgroundColor: Colors.red,
        snackPosition: SnackPosition.BOTTOM,
        mainButton: TextButton(
          onPressed: () {
            storage.write('token', 'guest');
            Get.toNamed(Routes.PROFILE_SHOW);
          },
          child: Text("Guest", style: TextStyle(color: Colors.white)),
        ),
      );
    }
  }
}
