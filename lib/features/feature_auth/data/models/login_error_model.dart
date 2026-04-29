/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation
library;

import 'dart:convert';

LoginErrorModel loginErrorModelFromJson(String str) => LoginErrorModel.fromJson(json.decode(str));

String loginErrorModelToJson(LoginErrorModel data) => json.encode(data.toJson());

class LoginErrorModel {
    LoginErrorModel({
        required this.message,
    });

    String message;

    factory LoginErrorModel.fromJson(Map<dynamic, dynamic> json) => LoginErrorModel(
        message: json["message"],
    );

    Map<dynamic, dynamic> toJson() => {
        "message": message,
    };
}
