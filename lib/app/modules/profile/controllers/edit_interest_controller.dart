import 'package:flutter/material.dart';
import 'package:flutter_chat_app/app/modules/profile/controllers/profile_show_controller.dart';
import 'package:flutter_chat_app/app/modules/profile/state/profile_state.dart';
import 'package:flutter_chat_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class EditInterestController extends GetxController {
  final ProfileShowController profileController = Get.find();

  var interests = <String>[].obs;

  final TextEditingController textController = TextEditingController();
  final FocusNode textFocusNode = FocusNode();

  @override
  void onInit() {
    super.onInit();
    final existingInterests = profileController.profile.value?.interests;
    if (existingInterests != null) {
      interests.assignAll(existingInterests);
    }
  }

  @override
  void onClose() {
    textController.dispose();
    textFocusNode.dispose();
    super.onClose();
  }

  void handleTextInput(String value) {
    final trimmed = value.trim();
    if (!interests.any((i) => i.toLowerCase() == trimmed.toLowerCase())) {
      interests.add(trimmed);
      textController.clear();
    }
  }

  Future<void> updateProfile() async {
    final updatedProfile = profileController.profile.value;

    if (updatedProfile == null) {
      Get.snackbar('Error', 'Profile not found');
      return;
    }

    updatedProfile.interests = interests.toList();

    profileController.state = ProfileLoading();

    final success = await profileController.repository.updateProfile(
      updatedProfile,
    );

    if (success) {
      profileController.profile.value = updatedProfile;
      profileController.loadProfile();

      interests.clear();
      textController.clear();

      Get.offAllNamed(Routes.PROFILE_SHOW);
    } else {
      Get.snackbar('Error', 'Failed to update profile');
    }
  }
}
