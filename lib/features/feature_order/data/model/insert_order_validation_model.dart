/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

InsertOrderValidationModel insertOrderValidationModelFromJson(String str) => InsertOrderValidationModel.fromJson(json.decode(str));

String insertOrderValidationModelToJson(InsertOrderValidationModel data) => json.encode(data.toJson());

class InsertOrderValidationModel {
    InsertOrderValidationModel({
        required this.message,
        required this.errors,
    });

    String message;
    Errors errors;

    factory InsertOrderValidationModel.fromJson(Map<dynamic, dynamic> json) => InsertOrderValidationModel(
        message: json["message"],
        errors: Errors.fromJson(json["errors"]),
    );

    Map<dynamic, dynamic> toJson() => {
        "message": message,
        "errors": errors.toJson(),
    };
}

class Errors {
    Errors({
        required this.carpets,
        required this.address,
        required this.mobile1,
        required this.customerId,
        required this.areaId,
    });

    List<String> ? carpets;
    List<String> ?  address;
    List<String> ? mobile1;
    List<String> ? customerId;
    List<String> ? areaId;

    factory Errors.fromJson(Map<dynamic, dynamic> json) => Errors(
        carpets:(json["carpets"] != null )?  List<String>.from(json["carpets"].map((x) => x)): null,
        address:(json["address"] != null )?  List<String>.from(json["address"].map((x) => x)): null,
        mobile1:(json["mobile1"] != null )?  List<String>.from(json["mobile1"].map((x) => x)): null,
        customerId:(json["customer_id"] != null )?  List<String>.from(json["customer_id"].map((x) => x)): null,
        areaId:(json["area_id"] != null )?  List<String>.from(json["area_id"].map((x) => x)): null,
    );

    Map<dynamic, dynamic> toJson() => {
        "carpets": List<dynamic>.from(carpets!.map((x) => x)),
        "address": List<dynamic>.from(address!.map((x) => x)),
        "mobile1": List<dynamic>.from(mobile1!.map((x) => x)),
        "customer_id": List<dynamic>.from(customerId!.map((x) => x)),
        "area_id": List<dynamic>.from(areaId!.map((x) => x)),
    };
}
