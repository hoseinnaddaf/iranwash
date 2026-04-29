/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

LoginResponse loginResponseFromJson(String str) => LoginResponse.fromJson(json.decode(str));

String loginResponseToJson(LoginResponse data) => json.encode(data.toJson());

class LoginResponse {
    LoginResponse({
        required this.user,
        required this.token,
    });

    User user;
    String token;

    factory LoginResponse.fromJson(Map<dynamic, dynamic> json) => LoginResponse(
        user: User.fromJson(json["user"]),
        token: json["token"],
    );

    Map<dynamic, dynamic> toJson() => {
        "user": user.toJson(),
        "token": token,
    };
}

class User {
    User({
        required this.name,
        required this.id,
        required this.username,
        required this.family,
    });

    String name;
    int id;
    String username;
    String family;

    factory User.fromJson(Map<dynamic, dynamic> json) => User(
        name: json["name"],
        id: json["id"],
        username: json["username"],
        family: json["family"],
    );

    Map<dynamic, dynamic> toJson() => {
        "name": name,
        "id": id,
        "username": username,
        "family": family,
    };
}
