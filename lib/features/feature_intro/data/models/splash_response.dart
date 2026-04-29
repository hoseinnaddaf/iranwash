/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation
library;

import 'dart:convert';

SplashResponse splashResponseFromJson(String str) => SplashResponse.fromJson(json.decode(str));

String splashResponseToJson(SplashResponse data) => json.encode(data.toJson());

class SplashResponse {
    SplashResponse({
        required this.message,
    });

    String message;

    factory SplashResponse.fromJson(Map<dynamic, dynamic> json) => SplashResponse(
        message: json["message"],
    );

    Map<dynamic, dynamic> toJson() => {
        "message": message,
    };
}
