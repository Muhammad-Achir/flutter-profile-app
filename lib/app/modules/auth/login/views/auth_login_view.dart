import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_app/app/routes/app_pages.dart';
import 'package:flutter_chat_app/app/widgets/background_widget.dart';
import 'package:flutter_chat_app/app/widgets/custom_text_field.dart';
import 'package:flutter_chat_app/app/widgets/gradient_button.dart';

import 'package:get/get.dart';

import '../controllers/auth_login_controller.dart';

class AuthLoginView extends GetView<AuthLoginController> {
  const AuthLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: () {
              Get.back();
            },
            borderRadius: BorderRadius.circular(50),
            splashColor: Colors.white.withValues(alpha: 0.1),
            highlightColor: Colors.white.withValues(alpha: 0.05),
            child: Row(
              children: [
                const SizedBox(width: 8), // jarak dari sisi kiri
                const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                ),
                const SizedBox(width: 4),
                const Text(
                  'Back',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
        ),
        leadingWidth: 100,
      ),
      body: BackgroundWidget(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 32),
                          const Text(
                            'Login',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 24),
                          CustomTextField(
                            controller: controller.emailController,
                            hintText: 'Enter Email',
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 16),
                          // CustomTextField(
                          //   controller: controller.usernameController,
                          //   hintText: 'Enter Username',
                          //   keyboardType: TextInputType.name,
                          // ),
                          // const SizedBox(height: 16),
                          Obx(
                            () => CustomTextField(
                              controller: controller.passwordController,
                              hintText: 'Enter Password',
                              obscureText: controller.obscureText.value,
                              keyboardType: TextInputType.number,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  controller.obscureText.value
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: Colors.amber,
                                ),
                                onPressed: controller.togglePasswordVisibility,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          GradientButton(
                            text: 'Login',
                            onPressed: controller.login,
                          ),
                          const SizedBox(height: 48),
                          Center(
                            child: RichText(
                              text: TextSpan(
                                text: "No account? ",
                                style: const TextStyle(color: Colors.white70),
                                children: [
                                  TextSpan(
                                    text: "Register here",
                                    style: const TextStyle(
                                      color: Colors.amber,
                                      decoration: TextDecoration.underline,
                                    ),
                                    recognizer:
                                        TapGestureRecognizer()
                                          ..onTap = () {
                                            Get.toNamed(Routes.AUTH_REGISTER);
                                          },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
