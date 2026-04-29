/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

OrdersModel ordersModelFromJson(String str) =>
    OrdersModel.fromJson(json.decode(str));

String ordersModelToJson(OrdersModel data) => json.encode(data.toJson());

class OrdersModel {
  OrdersModel({
    required this.perPage,
    required this.data,
    required this.lastPage,
    required this.firstPageUrl,
    required this.path,
    required this.total,
    required this.lastPageUrl,
    required this.from,
    required this.links,
    required this.to,
    required this.currentPage,
    required this.nextPageUrl,
    this.prevPageUrl,
  });

  int perPage;
  List<Datum> data;
  int lastPage;
  String firstPageUrl;
  String? nextPageUrl;
  String? prevPageUrl;
  String path;
  int total;
  String lastPageUrl;
  int from;
  List<Link> links;
  int to;
  int currentPage;

  factory OrdersModel.fromJson(Map<dynamic, dynamic> json) => OrdersModel(
    perPage: json["per_page"] ?? 0,
    data:
        json["data"] != null
            ? List<Datum>.from(json["data"].map((x) => Datum.fromJson(x)))
            : <Datum>[],
    lastPage: json["last_page"] ?? 0,
    firstPageUrl: json["first_page_url"] ?? "",
    nextPageUrl: json["next_page_url"],
    prevPageUrl: json["prev_page_url"] ?? "",
    path: json["path"] ?? "",
    total: json["total"] ?? 0,
    lastPageUrl: json["last_page_url"] ?? "",
    from: json["from"] ?? 0,
    links:
        json["links"] != null
            ? List<Link>.from(json["links"].map((x) => Link.fromJson(x)))
            : <Link>[],
    to: json["to"] ?? 0,
    currentPage: json["current_page"] ?? 0,
  );

  Map<dynamic, dynamic> toJson() => {
    "per_page": perPage,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "last_page": lastPage,
    "first_page_url": firstPageUrl,
    "next_page_url": nextPageUrl,
    "prev_page_url": prevPageUrl,
    "path": path,
    "total": total,
    "last_page_url": lastPageUrl,
    "from": from,
    "links": List<dynamic>.from(links.map((x) => x.toJson())),
    "to": to,
    "current_page": currentPage,
  };
}

class Datum {
  Datum({
    required this.payStatus,
    required this.address,
    required this.id,
    required this.backDate,
    required this.getDate,
    required this.inDriver,
    required this.customer,
    required this.status,
    required this.area,
    this.outDriver,
  });

  bool payStatus;
  String address;
  int id;
  String backDate;
  String getDate;
  String inDriver;
  String? outDriver;
  String customer;
  OrderStatus status;
  Area area;

  factory Datum.fromJson(Map<dynamic, dynamic> json) => Datum(
    payStatus: json["pay_status"] ?? false,
    address: json["address"] ?? "",
    id: json["id"] ?? 0,
    backDate: json["back_date"] ?? "",
    getDate: json["get_date"] ?? "",
    inDriver: json["in_driver"] ?? "",
    outDriver: json["out_driver"],
    customer: json["customer"] ?? "",
    status: OrderStatus.fromJson(json["status"] ?? {}),
    area: Area.fromJson(json["area"] ?? {}),
  );

  Map<dynamic, dynamic> toJson() => {
    "pay_status": payStatus,
    "address": address,
    "id": id,
    "back_date": backDate,
    "get_date": getDate,
    "in_driver": inDriver,
    "out_driver": outDriver,
    "customer": customer,
    "status": status.toJson(),
    "area": area.toJson(),
  };
}

class OrderStatus {
  OrderStatus({required this.name, required this.id});

  String name;
  int id;

  factory OrderStatus.fromJson(Map<dynamic, dynamic> json) =>
      OrderStatus(name: json["name"] ?? "", id: json["id"] ?? 0);

  Map<dynamic, dynamic> toJson() => {"name": name, "id": id};
}

class Area {
  Area({required this.id, required this.name});

  int id;
  String name;

  factory Area.fromJson(Map<dynamic, dynamic> json) =>
      Area(id: json["id"] ?? 0, name: json["name"] ?? "");

  Map<dynamic, dynamic> toJson() => {"id": id, "name": name};
}

class Link {
  Link({required this.active, required this.label, this.url});

  bool active;
  String label;
  String? url;

  factory Link.fromJson(Map<dynamic, dynamic> json) => Link(
    active: json["active"] ?? false,
    label: json["label"] ?? "",
    url: json["url"],
  );

  Map<dynamic, dynamic> toJson() => {
    "active": active,
    "label": label,
    "url": url,
  };
}
