/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

CustomersModel customersModelFromJson(String str) =>
    CustomersModel.fromJson(json.decode(str));

String customersModelToJson(CustomersModel data) => json.encode(data.toJson());

class CustomersModel {
  CustomersModel({
    required this.perPage,
    required this.data,
    required this.lastPage,
    required this.nextPageUrl,
    required this.firstPageUrl,
    required this.path,
    required this.total,
    required this.lastPageUrl,
    required this.from,
    required this.links,
    required this.to,
    required this.currentPage,
    this.prevPageUrl,
  });

  int perPage;
  List<Customer> data;
  int lastPage;
  String? nextPageUrl;
  String firstPageUrl;
  String path;
  int total;
  String lastPageUrl;
  String? prevPageUrl;
  int from;
  List<Link> links;
  int to;
  int currentPage;

  factory CustomersModel.fromJson(Map<dynamic, dynamic> json) => CustomersModel(
    perPage: json["per_page"] ?? 0,
    data:
        json["data"] != null
            ? List<Customer>.from(json["data"].map((x) => Customer.fromJson(x)))
            : <Customer>[],
    lastPage: json["last_page"] ?? 1,
    nextPageUrl: json["next_page_url"],
    firstPageUrl: json["first_page_url"] ?? "",
    path: json["path"] ?? "",
    total: json["total"] ?? 0,
    lastPageUrl: json["last_page_url"] ?? "",
    from: json["from"] ?? 0,
    links:
        json["links"] != null
            ? List<Link>.from(json["links"].map((x) => Link.fromJson(x)))
            : <Link>[],
    to: json["to"] ?? 0,
    currentPage: json["current_page"] ?? 1,
    prevPageUrl: json["prev_page_url"],
  );

  Map<dynamic, dynamic> toJson() => {
    "per_page": perPage,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "last_page": lastPage,
    "next_page_url": nextPageUrl,
    "first_page_url": firstPageUrl,
    "path": path,
    "total": total,
    "last_page_url": lastPageUrl,
    "from": from,
    "links": List<dynamic>.from(links.map((x) => x.toJson())),
    "to": to,
    "current_page": currentPage,
    "prev_page_url": prevPageUrl,
  };
}

class Customer {
  Customer({
    required this.area,
    required this.fullName,
    required this.address,
    required this.mobile,
    required this.id,
    this.mobile2,
    this.tell,
    this.name,
    this.family,
  });

  Area area;
  String fullName;
  String address;
  String mobile;
  int id;
  String? mobile2;
  String? tell;
  String? name;
  String? family;

  factory Customer.fromJson(Map<dynamic, dynamic> json) => Customer(
    area:
        json["area"] != null
            ? Area.fromJson(json["area"])
            : Area(name: "نامشخص", id: 0),
    fullName: json["full_name"] ?? "",
    address: json["address"] ?? "",
    mobile: json["mobile"] ?? "",
    id: json["id"] ?? 0,
    mobile2: json["mobile2"],
    tell: json["tell"],
    name: json["name"],
    family: json["family"],
  );

  Map<dynamic, dynamic> toJson() => {
    "area": area.toJson(),
    "full_name": fullName,
    "address": address,
    "mobile": mobile,
    "id": id,
    "mobile2": mobile2,
    "tell": tell,
    "name": name,
    "family": family,
  };
}

class Area {
  Area({required this.name, required this.id});

  String name;
  int id;

  factory Area.fromJson(Map<dynamic, dynamic> json) =>
      Area(name: json["name"] ?? "نامشخص", id: json["id"] ?? 0);

  Map<dynamic, dynamic> toJson() => {"name": name, "id": id};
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
