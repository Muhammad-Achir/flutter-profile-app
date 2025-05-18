import 'dart:convert';

class ProfileModel {
    String? email;
    String? username;
    String? name;
    String? birthday;
    String? horoscope;
    String? zodiac;
    int? height;
    int? weight;
    List<String>? interests;

    ProfileModel({
        this.email,
        this.username,
        this.name,
        this.birthday,
        this.horoscope,
        this.zodiac,
        this.height,
        this.weight,
        this.interests,
    });

    factory ProfileModel.fromRawJson(String str) => ProfileModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        email: json["email"],
        username: json["username"],
        name: json["name"],
        birthday: json["birthday"],
        horoscope: json["horoscope"],
        zodiac: json["zodiac"],
        height: json["height"],
        weight: json["weight"],
        interests: json["interests"] == null ? [] : List<String>.from(json["interests"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "email": email,
        "username": username,
        "name": name,
        "birthday": birthday,
        "horoscope": horoscope,
        "zodiac": zodiac,
        "height": height,
        "weight": weight,
        "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
    };
}
