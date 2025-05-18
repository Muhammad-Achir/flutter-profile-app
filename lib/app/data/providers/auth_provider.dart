import 'package:flutter_chat_app/app/data/models/auth/auth_model.dart';
import 'package:get/get.dart';

class AuthProvider extends GetConnect{
  final String _baseUrl = 'https://techtest.youapp.ai/api';

  /// Register user
  Future<Response> register(AuthModel request) {
    return post('$_baseUrl/register', request.toJson());
  }

  /// Login user
  Future<Response> login(AuthModel request) {
    return post('$_baseUrl/login', request.toJson());
  }
}