import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_chat_app/app/modules/profile/controllers/edit_profile_form_controller.dart';
import 'package:flutter_chat_app/app/modules/profile/features/input_decoration.dart';
import 'package:flutter_chat_app/app/modules/profile/widgets/form_row.dart';
import 'package:get/get.dart';

List<Widget> editProfileForm(BuildContext context) {
  final EditProfileFormController controller = Get.find();

  return [
    GestureDetector(
      onTap: () => controller.pickImage(context),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color.fromARGB(43, 217, 217, 217),
              borderRadius: BorderRadius.circular(16),
              image:
                  controller.imagePath.value.isNotEmpty
                      ? DecorationImage(
                        image: FileImage(File(controller.imagePath.value)),
                        fit: BoxFit.cover,
                      )
                      : null,
            ),
            child:
                controller.imagePath.value.isEmpty
                    ? ShaderMask(
                      shaderCallback:
                          (bounds) => const LinearGradient(
                            colors: [
                              Color(0xFFFFD700),
                              Colors.white,
                              Color(0xFFFFD700),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ).createShader(bounds),
                      child: const Icon(Icons.add, color: Colors.white),
                    )
                    : null,
          ),

          const SizedBox(width: 12),
          const Text('Add image', style: TextStyle(color: Colors.white)),
        ],
      ),
    ),
    const SizedBox(height: 20),
    FormRow(
      label: 'Display name:',
      field: TextField(
        controller: controller.displayNameController,
        decoration: defaultInputDecoration("Enter name"),
        textAlign: TextAlign.right,
        style: const TextStyle(color: Colors.white),
      ),
    ),
    FormRow(
      label: 'Gender:',
      field: Obx(
        () => DropdownButtonFormField<String>(
          value: controller.selectedGender.value,
          decoration: defaultInputDecoration("Select Gender"),
          dropdownColor: const Color.fromARGB(255, 43, 43, 43),
          style: const TextStyle(color: Colors.white),
          isExpanded: true,
          alignment: Alignment.centerRight,
          hint: Align(
            alignment: Alignment.centerRight,
            child: Text(
              'Select Gender',
              style: TextStyle(color: Colors.grey[500]),
            ),
          ),
          items:
              ['Male', 'Female'].map((gender) {
                return DropdownMenuItem<String>(
                  value: gender,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(gender),
                  ),
                );
              }).toList(),
          onChanged: (value) {
            controller.selectedGender.value = value!;
          },
        ),
      ),
    ),
    FormRow(
      label: 'Birthday:',
      field: Obx(
        () => GestureDetector(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (picked != null) {
              controller.selectedDate.value = picked;
              controller.setZodiacController(picked);
              controller.setHoroscopeController(picked);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: const Color.fromARGB(43, 217, 217, 217),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0x38FFFFFF), width: 1.5),
            ),
            width: double.infinity,
            child: Text(
              controller.birthdayFormatted.isEmpty
                  ? 'DD MM YYYY'
                  : controller.birthdayFormatted,
              style: TextStyle(
                color:
                    controller.birthdayFormatted.isEmpty
                        ? Colors.grey[500]
                        : Colors.white,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ),
      ),
    ),
    FormRow(
      label: 'Horoscope:',
      field: TextField(
        enabled: false,
        controller: controller.horoscopeController,
        decoration: defaultInputDecoration("--").copyWith(
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(width: 1.5, color: Color(0x38FFFFFF)),
          ),
        ),
        textAlign: TextAlign.right,
        style: TextStyle(color: Colors.grey[500]),
      ),
    ),
    FormRow(
      label: 'Zodiac:',
      field: TextField(
        enabled: false,
        controller: controller.zodiacController,
        decoration: defaultInputDecoration("--").copyWith(
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(width: 1.5, color: Color(0x38FFFFFF)),
          ),
        ),
        textAlign: TextAlign.right,
        style: TextStyle(color: Colors.grey[500]),
      ),
    ),
    FormRow(
      label: 'Height:',
      field: TextField(
        controller: controller.heightController,
        keyboardType: TextInputType.number,
        decoration: defaultInputDecoration("Add height").copyWith(
          suffixText: 'cm',
          suffixStyle: const TextStyle(color: Colors.white),
        ),
        textAlign: TextAlign.right,
        style: const TextStyle(color: Colors.white),
      ),
    ),
    FormRow(
      label: 'Weight:',
      field: TextField(
        controller: controller.weightController,
        keyboardType: TextInputType.number,
        decoration: defaultInputDecoration("Add weight").copyWith(
          suffixText: 'kg',
          suffixStyle: const TextStyle(color: Colors.white),
        ),
        textAlign: TextAlign.right,
        style: const TextStyle(color: Colors.white),
      ),
    ),
  ];
}
