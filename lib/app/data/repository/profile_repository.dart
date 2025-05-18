import 'package:flutter_chat_app/app/data/models/profile/profile_model.dart';
import 'package:flutter_chat_app/app/data/providers/profile_profider.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ProfileRepository {
  final ProfileProvider _provider = Get.find<ProfileProvider>();
    final _storage = GetStorage();


  Future<ProfileModel?> getProfile() async {
     final token = _storage.read<String>('token');

    if (token == 'guest') {
      return _mockProfile();
    }

    final response = await _provider.getProfile();
    if (response.isOk && response.body != null) {
      return ProfileModel.fromJson(response.body['data']);
    } else {
      return null;
    }
  }

  Future<bool> createProfile(ProfileModel profile) async {
    final response = await _provider.createProfile(profile);
    return response.isOk;
  }

  Future<bool> updateProfile(ProfileModel profile) async {
    final response = await _provider.updateProfile(profile);
    return response.isOk;
  }

  ProfileModel _mockProfile() {
    return ProfileModel(
      username: 'mock_user',
      name: 'Guest Name',
      birthday: '12-30-2000',
      horoscope: 'Capricorn',
      zodiac: 'Goat',
      height: 170,
      weight: 60,
      interests: ['Reading', 'Gaming', 'Mocking'],
    );
  }
}
