/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

RequestsModel requestsModelFromJson(String str) =>
    RequestsModel.fromJson(json.decode(str));

String requestsModelToJson(RequestsModel data) => json.encode(data.toJson());

class RequestsModel {
  RequestsModel({
    required this.perPage,
    required this.data,
    required this.lastPage,
    this.prevPageUrl,
    required this.firstPageUrl,
    required this.path,
    required this.total,
    required this.lastPageUrl,
    this.nextPageUrl,
    required this.from,
    required this.links,
    required this.to,
    required this.currentPage,
  });

  int perPage;
  List<Datum> data;
  int lastPage;
  String? prevPageUrl;
  String firstPageUrl;
  String path;
  int total;
  String lastPageUrl;
  String? nextPageUrl;
  int from;
  List<Link> links;
  int to;
  int currentPage;

  factory RequestsModel.fromJson(Map<dynamic, dynamic> json) {
    return RequestsModel(
      perPage:
          (json["perPage"] is int)
              ? json["perPage"]
              : int.tryParse(json["perPage"]?.toString() ?? "0") ?? 0,
      data: List<Datum>.from(
        (json["data"] ?? []).map((x) => Datum.fromJson(x)),
      ),
      lastPage:
          (json["lastPage"] is int)
              ? json["lastPage"]
              : int.tryParse(json["lastPage"]?.toString() ?? "1") ?? 1,
      prevPageUrl: json["prevPageUrl"],
      firstPageUrl: json["firstPageUrl"] ?? "",
      path: json["path"] ?? "",
      total:
          (json["total"] is int)
              ? json["total"]
              : int.tryParse(json["total"]?.toString() ?? "0") ?? 0,
      lastPageUrl: json["lastPageUrl"] ?? "",
      nextPageUrl: json["nextPageUrl"],
      from:
          (json["from"] is int)
              ? json["from"]
              : int.tryParse(json["from"]?.toString() ?? "0") ?? 0,
      links: List<Link>.from(
        (json["links"] ?? []).map((x) => Link.fromJson(x)),
      ),
      to:
          (json["to"] is int)
              ? json["to"]
              : int.tryParse(json["to"]?.toString() ?? "0") ?? 0,
      currentPage:
          (json["current_page"] is int)
              ? json["current_page"]
              : int.tryParse(json["current_page"]?.toString() ?? "1") ?? 1,
    );
  }

  Map<dynamic, dynamic> toJson() => {
    "per_page": perPage,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "last_page": lastPage,
    "prev_page_url": prevPageUrl,
    "first_page_url": firstPageUrl,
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
    required this.area,
    required this.creator,
    required this.address,
    this.mobile,
    required this.createdAt,
    required this.id,
    required this.title,
    required this.getDate,
    required this.customer,
    this.tell,
    required this.getAmPm,
    required this.status,
  });

  Area area;
  String creator;
  String address;
  String? mobile;
  String createdAt;
  int id;
  String title;
  String getDate;
  Customer customer;
  String? tell;
  String getAmPm;
  String status;

  factory Datum.fromJson(Map<dynamic, dynamic> json) => Datum(
    area: Area.fromJson(json["area"] ?? {"name": "", "id": 0}),
    creator: json["creator"] ?? "",
    address: json["address"] ?? "",
    mobile: json["mobile"],
    createdAt: json["created_at"] ?? "",
    id: json["id"] ?? 0,
    title: json["title"] ?? "",
    getDate: json["get_date"] ?? "",
    customer: Customer.fromJson(
      json["customer"] ?? {"name": "", "id": 0, "family": ""},
    ),
    tell: json["tell"],
    getAmPm: json["get_am_pm"] ?? "",
    status: json["status"] ?? "",
  );

  Map<dynamic, dynamic> toJson() => {
    "area": area.toJson(),
    "creator": creator,
    "address": address,
    "mobile": mobile,
    "created_at": createdAt,
    "id": id,
    "title": title,
    "get_date": getDate,
    "customer": customer.toJson(),
    "tell": tell,
    "get_am_pm": getAmPm,
    "status": status,
  };
}

class Area {
  Area({required this.name, required this.id});

  String name;
  int id;

  factory Area.fromJson(Map<dynamic, dynamic> json) =>
      Area(name: json["name"] ?? "", id: json["id"] ?? 0);

  Map<dynamic, dynamic> toJson() => {"name": name, "id": id};
}

class Customer {
  Customer({required this.name, required this.id, required this.family});

  String name;
  int id;
  String family;

  factory Customer.fromJson(Map<dynamic, dynamic> json) => Customer(
    name: json["name"] ?? "",
    id: json["id"] ?? 0,
    family: json["family"] ?? "",
  );

  Map<dynamic, dynamic> toJson() => {"name": name, "id": id, "family": family};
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
