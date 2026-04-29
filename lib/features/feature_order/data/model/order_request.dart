import 'dart:convert';

class OrderRequest {
  // Singleton pattern
  static final OrderRequest _instance = OrderRequest._internal();

  factory OrderRequest() {
    return _instance;
  }

  OrderRequest._internal();

  // Order data
  String? getDate;
  String? requestId;
  String? latitude;
  String? longitude;
  bool payStatus = true;
  int? customerId;
  String? customerName;
  String? customerFamily;
  String? mobile1;
  String? mobile2;
  int? areaId;
  String? areaName;
  String? address;
  List<CarpetItem> carpets = [];

  void reset() {
    getDate = null;
    requestId = null;
    latitude = null;
    longitude = null;
    payStatus = true;
    customerId = null;
    customerName = null;
    customerFamily = null;
    mobile1 = null;
    mobile2 = null;
    areaId = null;
    areaName = null;
    address = null;
    carpets = [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      "get_date": getDate,
      "latitude": latitude ?? "35.6892",
      "longitude": longitude ?? "51.3890",
      "pay_status": payStatus,
      "customer_id": customerId,
      "mobile1": mobile1,
      "mobile2": mobile2,
      "area_id": areaId,
      "area_name": areaName,
      "address": address,
      "carpets": carpets.map((carpet) => carpet.toJson()).toList(),
    };

    // Add customer name and family if they exist
    if (customerName != null && customerName!.isNotEmpty) {
      json["customer_name"] = customerName;
    }
    if (customerFamily != null && customerFamily!.isNotEmpty) {
      json["customer_family"] = customerFamily;
    }

    // Only include requestId if it's not null
    if (requestId != null) {
      json["request_id"] = requestId;
    }

    return json;
  }

  String toJsonString() {
    return json.encode(toJson());
  }

  void addCarpet(int id, int count, String description, {int? meter}) {
    // Check if carpet already exists in the list
    final existingIndex = carpets.indexWhere((item) => item.id == id);

    if (existingIndex >= 0) {
      // Update existing item
      carpets[existingIndex].count += count;
      if (meter != null) {
        carpets[existingIndex].meter = meter;
      }
    } else {
      // Add new item
      carpets.add(
        CarpetItem(
          id: id,
          count: count,
          description: description,
          meter: meter,
        ),
      );
    }
  }

  void removeCarpet(int id) {
    carpets.removeWhere((carpet) => carpet.id == id);
  }

  void updateCarpetCount(int id, int count) {
    final carpetIndex = carpets.indexWhere((carpet) => carpet.id == id);
    if (carpetIndex != -1) {
      carpets[carpetIndex].count = count;
    }
  }
}

class CarpetItem {
  final int id;
  int count;
  final String description;
  int? meter;

  CarpetItem({
    required this.id,
    required this.count,
    required this.description,
    this.meter,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      "id": id,
      "count": count,
      "description": description,
    };
    if (meter != null) {
      json["meter"] = meter!;
    }
    return json;
  }
}
