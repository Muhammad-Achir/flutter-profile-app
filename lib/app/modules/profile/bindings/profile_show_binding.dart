import 'package:flutter_chat_app/app/data/providers/profile_profider.dart';
import 'package:flutter_chat_app/app/data/repository/profile_repository.dart';
import 'package:flutter_chat_app/app/modules/profile/controllers/edit_interest_controller.dart';
import 'package:flutter_chat_app/app/modules/profile/controllers/edit_profile_form_controller.dart';
import 'package:get/get.dart';

import '../controllers/profile_show_controller.dart';

class ProfileShowBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileProvider());
    Get.lazyPut(() => ProfileRepository());

    Get.lazyPut(() => ProfileShowController(repository: Get.find()));

    Get.lazyPut<EditProfileFormController>(() => EditProfileFormController());
    Get.lazyPut<EditInterestController>(() => EditInterestController());
  }
}
