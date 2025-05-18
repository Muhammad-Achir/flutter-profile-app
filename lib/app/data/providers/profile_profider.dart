import 'package:flutter_chat_app/app/data/models/profile/profile_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ProfileProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = 'https://techtest.youapp.ai/api';
    httpClient.addRequestModifier<dynamic>((request) async {
      final storage = GetStorage();
      final token = storage.read('token');
      if (token != null) {
        request.headers['x-access-token'] = token;
      }
      return request;
    });
  }

  // Get Profile
  Future<Response> getProfile() async {
    return get('/getProfile');
  }

  // Create Profile
  Future<Response> createProfile(ProfileModel profile) async {
    return post('/createProfile', profile.toJson());
  }

  // Update Profile
  Future<Response> updateProfile(ProfileModel profile) async {
    return put('/updateProfile', profile.toJson());
  }
}
