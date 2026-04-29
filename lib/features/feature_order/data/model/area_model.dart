/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

AreaModel areaModelFromJson(String str) => AreaModel.fromJson(json.decode(str));

String areaModelToJson(AreaModel data) => json.encode(data.toJson());

class AreaModel {
  AreaModel({required this.data});

  List<Datum> data;

  factory AreaModel.fromJson(Map<dynamic, dynamic> json) => AreaModel(
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<dynamic, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  Datum({required this.children, required this.name, required this.id});

  List<Child> children;
  String name;
  int id;

  factory Datum.fromJson(Map<dynamic, dynamic> json) => Datum(
    children: List<Child>.from(json["children"].map((x) => Child.fromJson(x))),
    name: json["name"],
    id: json["id"],
  );

  Map<dynamic, dynamic> toJson() => {
    "children": List<dynamic>.from(children.map((x) => x.toJson())),
    "name": name,
    "id": id,
  };
}

class Child {
  Child({required this.name, required this.id});

  String name;
  int id;

  factory Child.fromJson(Map<dynamic, dynamic> json) =>
      Child(name: json["name"], id: json["id"]);

  Map<dynamic, dynamic> toJson() => {"name": name, "id": id};
}
