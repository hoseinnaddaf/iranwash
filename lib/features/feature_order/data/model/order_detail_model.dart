/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

OrderDetailModel orderDetailModelFromJson(String str) =>
    OrderDetailModel.fromJson(json.decode(str));

String orderDetailModelToJson(OrderDetailModel data) =>
    json.encode(data.toJson());

class OrderDetailModel {
  OrderDetailModel({
    this.area,
    this.carpets,
    this.payPrice,
    this.address,
    this.mobile,
    this.outDriver,
    this.backDate,
    this.payStatus,
    this.price,
    this.id,
    this.getDate,
    this.inDriver,
    this.customer,
    this.status,
    this.latitude,
    this.longitude,
  });

  Area? area;
  List<Carpet>? carpets;
  int? payPrice;
  String? address;
  String? mobile;
  String? outDriver;
  String? backDate;
  bool? payStatus;
  int? price;
  int? id;
  String? getDate;
  String? inDriver;
  String? customer;
  Area? status;
  double? latitude;
  double? longitude;

  factory OrderDetailModel.fromJson(Map<dynamic, dynamic> json) =>
      OrderDetailModel(
        area: json["area"] != null ? Area.fromJson(json["area"]) : null,
        carpets:
            json["carpets"] != null
                ? List<Carpet>.from(
                  json["carpets"].map((x) => Carpet.fromJson(x)),
                )
                : [],
        payPrice: json["pay_price"],
        address: json["address"],
        mobile: json["mobile"],
        outDriver: json["out_driver"],
        backDate: json["back_date"],
        payStatus: json["pay_status"],
        price: json["price"],
        id: json["id"],
        getDate: json["get_date"],
        inDriver: json["in_driver"],
        customer: json["customer"],
        status: json["status"] != null ? Area.fromJson(json["status"]) : null,
        latitude:
            json["latitude"] != null
                ? double.tryParse(json["latitude"].toString())
                : null,
        longitude:
            json["longitude"] != null
                ? double.tryParse(json["longitude"].toString())
                : null,
      );

  Map<dynamic, dynamic> toJson() => {
    "area": area?.toJson(),
    "carpets":
        carpets != null
            ? List<dynamic>.from(carpets!.map((x) => x.toJson()))
            : [],
    "pay_price": payPrice,
    "address": address,
    "mobile": mobile,
    "out_driver": outDriver,
    "back_date": backDate,
    "pay_status": payStatus,
    "price": price,
    "id": id,
    "get_date": getDate,
    "in_driver": inDriver,
    "customer": customer,
    "status": status?.toJson(),
    "latitude": latitude,
    "longitude": longitude,
  };
}

class Area {
  Area({this.name, this.id});

  String? name;
  int? id;

  factory Area.fromJson(Map<dynamic, dynamic> json) =>
      Area(name: json["name"], id: json["id"]);

  Map<dynamic, dynamic> toJson() => {"name": name, "id": id};
}

class Carpet {
  Carpet({
    this.id,
    this.name,
    this.showMeter,
    this.counts,
    this.meter,
    this.price,
    this.sumPrice,
  });

  int? id;
  String? name;
  bool? showMeter;
  int? counts;
  int? meter;
  int? price;
  int? sumPrice;

  factory Carpet.fromJson(Map<dynamic, dynamic> json) => Carpet(
    id: json["id"],
    name: json["name"],
    showMeter: json["show_meter"],
    counts: json["counts"],
    meter: json["meter"],
    price: json["price"],
    sumPrice: json["sum_price"],
  );

  Map<dynamic, dynamic> toJson() => {
    "id": id,
    "name": name,
    "counts": counts,
    "meter": meter,
    "price": price,
    "sum_price": sumPrice,
  };
}
