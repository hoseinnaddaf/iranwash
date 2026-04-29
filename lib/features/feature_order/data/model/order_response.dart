/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

OrderResponse orderResponseFromJson(String str) => OrderResponse.fromJson(json.decode(str));

String orderResponseToJson(OrderResponse data) => json.encode(data.toJson());

class OrderResponse {
    OrderResponse({
        required this.area,
        required this.payPrice,
        required this.address,
        required this.backDate,
        required this.payStatus,
        required this.price,
        required this.id,
        required this.getDate,
        required this.inDriver,
        required this.customer,
        required this.transPrice,
        required this.status,
    });

    Area area;
    int payPrice;
    String address;
    String backDate;
    bool payStatus;
    int price;
    int id;
    String getDate;
    String inDriver;
    String customer;
    int transPrice;
    Area status;

    factory OrderResponse.fromJson(Map<dynamic, dynamic> json) => OrderResponse(
        area: Area.fromJson(json["area"]),
        payPrice: json["pay_price"],
        address: json["address"],
        backDate: json["back_date"],
        payStatus: json["pay_status"],
        price: json["price"],
        id: json["id"],
        getDate: json["get_date"],
        inDriver: json["in_driver"],
        customer: json["customer"],
        transPrice: json["trans_price"],
        status: Area.fromJson(json["status"]),
    );

    Map<dynamic, dynamic> toJson() => {
        "area": area.toJson(),
        "pay_price": payPrice,
        "address": address,
        "back_date": backDate,
        "pay_status": payStatus,
        "price": price,
        "id": id,
        "get_date": getDate,
        "in_driver": inDriver,
        "customer": customer,
        "trans_price": transPrice,
        "status": status.toJson(),
    };
}

class Area {
    Area({
        required this.name,
        required this.id,
    });

    String name;
    int id;

    factory Area.fromJson(Map<dynamic, dynamic> json) => Area(
        name: json["name"],
        id: json["id"],
    );

    Map<dynamic, dynamic> toJson() => {
        "name": name,
        "id": id,
    };
}
