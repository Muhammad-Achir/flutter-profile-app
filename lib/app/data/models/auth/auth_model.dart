import 'dart:convert';

class AuthModel {
    String email;
    String username;
    String password;

    AuthModel({
        required this.email,
        required this.username,
        required this.password,
    });

    factory AuthModel.fromRawJson(String str) => AuthModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
        email: json["email"],
        username: json["username"],
        password: json["password"],
    );

    Map<String, dynamic> toJson() => {
        "email": email,
        "username": username,
        "password": password,
    };
}
