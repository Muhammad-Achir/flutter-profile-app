import 'package:flutter/widgets.dart';
import 'package:flutter_chat_app/app/data/models/profile/profile_model.dart';
import 'package:flutter_chat_app/app/modules/profile/controllers/profile_show_controller.dart';
import 'package:flutter_chat_app/app/modules/profile/state/profile_state.dart';
import 'package:flutter_chat_app/app/modules/profile/widgets/about_row.dart';
import 'package:get/get.dart';

List<Widget> profileShowList() {
  final ProfileShowController controller = Get.find();
  final state = controller.state;
  late ProfileModel profile;
  if (state is ProfileLoaded) {
    profile = state.profile;
  }

  String height = "-";
  if (profile.height != null) {
    height = "${profile.height} cm";
  }

  String weight = "-";
  if (profile.weight != null) {
    weight = "${profile.weight} kg";
  }

  return [
    AboutRow(label: 'Birthday', value: controller.formattedBirthday),
    AboutRow(label: 'Horoscope', value: profile.horoscope ?? '-'),
    AboutRow(label: 'Zodiac', value: profile.zodiac ?? '-'),
    AboutRow(label: 'Height', value: height),
    AboutRow(label: 'Weight', value: weight),
  ];
}
