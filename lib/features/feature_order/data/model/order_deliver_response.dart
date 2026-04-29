/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

OrderDeliverResponse orderDeliverResponseFromJson(String str) => OrderDeliverResponse.fromJson(json.decode(str));

String orderDeliverResponseToJson(OrderDeliverResponse data) => json.encode(data.toJson());

class OrderDeliverResponse {
    OrderDeliverResponse({
        required this.message,
    });

    String message;

    factory OrderDeliverResponse.fromJson(Map<dynamic, dynamic> json) => OrderDeliverResponse(
        message: json["message"],
    );

    Map<dynamic, dynamic> toJson() => {
        "message": message,
    };
}
