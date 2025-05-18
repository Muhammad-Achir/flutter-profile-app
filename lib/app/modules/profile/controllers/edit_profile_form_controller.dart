import 'package:flutter/material.dart';
import 'package:flutter_chat_app/app/data/models/profile/profile_model.dart';
import 'package:flutter_chat_app/app/modules/profile/controllers/profile_show_controller.dart';
import 'package:flutter_chat_app/app/modules/profile/state/profile_state.dart';
import 'package:flutter_chat_app/app/utils/horoscope/get_horoscope.dart';
import 'package:flutter_chat_app/app/utils/zodiac/get_zodiac.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class EditProfileFormController extends GetxController {
  final ProfileShowController profileController = Get.find();

  final displayNameController = TextEditingController();
  final horoscopeController = TextEditingController();
  final zodiacController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  final selectedGender = RxnString();
  final selectedDate = Rxn<DateTime>();

  final RxString imagePath = ''.obs;

  @override
  void onClose() {
    displayNameController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.onClose();
  }

  void enterEditMode() {
    profileController.isInEditMode.value = true;

    if (profileController.isInEditMode.value) {
      final data = profileController.profile.value;

      if (data != null) {
        displayNameController.text = data.name ?? '';
        horoscopeController.text = data.horoscope ?? '';
        zodiacController.text = data.zodiac ?? '';
        heightController.text = data.height?.toString() ?? '';
        weightController.text = data.weight?.toString() ?? '';
        // selectedGender.value = data.gender;

        if (data.birthday != null && data.birthday!.isNotEmpty) {
          try {
            final parsedDate = DateFormat(
              'MM-dd-yyyy',
            ).parseStrict(data.birthday!);
            selectedDate.value = parsedDate;
          } catch (e) {
            selectedDate.value = null;
          }
        } else {
          selectedDate.value = null;
        }
      }
    }
  }

  Future<void> updateProfile() async {
    profileController.isInEditMode.value = false;

    profileController.state = ProfileLoading();

    String date = DateFormat('MM-dd-yyyy').format(selectedDate.value!);

    final updatedProfile = ProfileModel(
      name: displayNameController.text.trim(),
      horoscope: horoscopeController.text.trim(),
      zodiac: zodiacController.text.trim(),
      height: int.tryParse(heightController.text) ?? 0,
      weight: int.tryParse(weightController.text) ?? 0,
      birthday: date,
      interests: profileController.profile.value!.interests,
    );

    final success = await profileController.repository.updateProfile(
      updatedProfile,
    );

    if (success) {
      profileController.profile.value = updatedProfile;
      profileController.loadProfile();
      return;
    } else {
      Get.snackbar('Error', 'Failed to update profile');
    }

    // for mock only start
    profileController.profile.value = updatedProfile;
    profileController.state = ProfileLoaded(updatedProfile);
    // end mock
  }

  String get birthdayFormatted {
    if (selectedDate.value == null) return '';
    final date = selectedDate.value!;
    return '${date.day.toString().padLeft(2, '0')} '
        '${date.month.toString().padLeft(2, '0')} '
        '${date.year}';
  }

  setHoroscopeController(DateTime date) {
    horoscopeController.text = getHoroscope(date);
  }

  setZodiacController(DateTime date) {
    zodiacController.text = getZodiac(date);
  }

  Future<void> pickImage(BuildContext context) async {
    final source = await showDialog<ImageSource>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Select Image'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text('Camera'),
                  onTap: () => Navigator.pop(context, ImageSource.camera),
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Gallery'),
                  onTap: () => Navigator.pop(context, ImageSource.gallery),
                ),
              ],
            ),
          ),
    );

    if (source != null) {
      final pickedImage = await ImagePicker().pickImage(source: source);
      if (pickedImage != null) {
        imagePath.value = pickedImage.path;
      }
    }
  }
}
