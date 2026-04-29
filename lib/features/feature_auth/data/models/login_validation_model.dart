/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation
library;

import 'dart:convert';

LoginValidationModel loginValidationModelFromJson(String str) => LoginValidationModel.fromJson(json.decode(str));

String loginValidationModelToJson(LoginValidationModel data) => json.encode(data.toJson());

class LoginValidationModel {
    LoginValidationModel({
        required this.errors,
    });

    Errors errors;

    factory LoginValidationModel.fromJson(Map<dynamic, dynamic> json) => LoginValidationModel(
        errors: Errors.fromJson(json["errors"]),
    );

    Map<dynamic, dynamic> toJson() => {
        "errors": errors.toJson(),
    };

}

class Errors {
    Errors({
        required this.password,
        required this.email,
    });

    List<String> ? password;
    List<String> ? email;

    factory Errors.fromJson(Map<dynamic, dynamic> json) => Errors(
        password: (json["password"] !=null ) ? List<String>.from(json["password"].map((x) => x)) :null,
        email:    (json["email"] !=null ) ?List<String>.from(json["email"].map((x) => x)) :null,
    );

    Map<dynamic, dynamic> toJson() => {
        "password": List<dynamic>.from(password!.map((x) => x)),
        "email": List<dynamic>.from(email!.map((x) => x)),
    };

    List<String> getErrors()
    {
        List<String>  errors = [] ;

        if (email != null) {
        errors.addAll(email!) ;
        }
        if (password != null) {
            errors.addAll(password!);
        }


        return errors ;
    }


}
