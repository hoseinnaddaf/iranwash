/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

ServiceModel serviceModelFromJson(String str) =>
    ServiceModel.fromJson(json.decode(str));

String serviceModelToJson(ServiceModel data) => json.encode(data.toJson());

class ServiceModel {
  ServiceModel({required this.data});

  List<Datum> data;

  factory ServiceModel.fromJson(Map<dynamic, dynamic> json) => ServiceModel(
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<dynamic, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  Datum({
    required this.price,
    required this.name,
    required this.id,
    required this.inputMode,
  });

  int price;
  String name;
  int id;
  String inputMode;

  factory Datum.fromJson(Map<dynamic, dynamic> json) => Datum(
    price: json["price"],
    name: json["name"],
    id: json["id"],
    inputMode: json["input_mode"],
  );

  Map<dynamic, dynamic> toJson() => {
    "price": price,
    "name": name,
    "id": id,
    "input_mode": inputMode,
  };
}
