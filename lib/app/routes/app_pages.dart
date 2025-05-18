import 'package:flutter_chat_app/app/modules/profile/views/edit_interest_view.dart';
import 'package:get/get.dart';

import '../modules/auth/login/bindings/auth_login_binding.dart';
import '../modules/auth/login/views/auth_login_view.dart';
import '../modules/auth/register/bindings/auth_register_binding.dart';
import '../modules/auth/register/views/auth_register_view.dart';
import '../modules/profile/bindings/profile_show_binding.dart';
import '../modules/profile/views/profile_show_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.AUTH_LOGIN;

  static final routes = [
    GetPage(
      name: Routes.AUTH_LOGIN,
      page: () => const AuthLoginView(),
      binding: AuthLoginBinding(),
    ),
    GetPage(
      name: Routes.AUTH_REGISTER,
      page: () => const AuthRegisterView(),
      binding: AuthRegisterBinding(),
    ),
    GetPage(
      name: Routes.PROFILE_SHOW,
      page: () => const ProfileShowView(),
      binding: ProfileShowBinding(),
    ),
    GetPage(
      name: Routes.PROFILE_INTEREST,
      page: () =>  EditInterestView(),
      binding: ProfileShowBinding(),
    ),
  ];
}
