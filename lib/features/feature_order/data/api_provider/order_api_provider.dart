import 'package:dio/dio.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';
import 'package:iranwash/features/feature_order/data/model/orders_model.dart';

import '../../../../config/constants.dart';
import '../../../../core/error_handling/check_exceptions.dart';
import '../../../../locator.dart';

class OrderApiProvider {
  final Dio dio;
  PrefsOperator prefsOperator = locator();

  OrderApiProvider(this.dio);

  dynamic getOrdersNew(
    pageNumber,
    orderId,
    date,
    customer_name, {
    String? latitude,
    String? longitude,
  }) async {
    String? token = prefsOperator.getUserBearerToken();

    print("token" + token!);
    Map<String, dynamic> queryParameters = {
      'page': pageNumber,
      'id': orderId ?? '',
      'get_date': date ?? '',
      'customer': customer_name ?? '',
    };

    // اضافه کردن موقعیت مکانی به پارامترهای درخواست
    if (latitude != null && longitude != null) {
      queryParameters['latitude'] = latitude;
      queryParameters['longitude'] = longitude;
    }

    print("query : " + queryParameters.toString());

    final response = await dio
        .get(
          "${Constants.baseUrl}/orders/new",
          queryParameters: queryParameters,
          options: Options(
            headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
          ),
        )
        .then((response) {
          if (response.statusCode == 200) {
            return response;
          }
        })
        .onError((DioError error, stackTrace) {
          return CheckExceptions.response(error.response!);
        });

    return response;
  }

  dynamic getOrdersReady(
    pageNumber,
    orderId,
    date,
    customer_name, {
    String? latitude,
    String? longitude,
  }) async {
    String? token = prefsOperator.getUserBearerToken();

    Map<String, dynamic> queryParameters = {
      'page': pageNumber,
      'id': orderId ?? '',
      'get_date': date ?? '',
      'customer': customer_name ?? '',
    };

    // اضافه کردن موقعیت مکانی به پارامترهای درخواست
    if (latitude != null && longitude != null) {
      queryParameters['latitude'] = latitude;
      queryParameters['longitude'] = longitude;
    }

    final response = await dio
        .get(
          "${Constants.baseUrl}/orders/ready",
          queryParameters: queryParameters,
          options: Options(
            headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
          ),
        )
        .then((response) {
          if (response.statusCode == 200) {
            return response;
          }
        })
        .onError((DioError error, stackTrace) {
          return CheckExceptions.response(error.response!);
        });

    return response;
  }

  dynamic getAreas() async {
    String? token = prefsOperator.getUserBearerToken();

    final response = await dio
        .get(
          "${Constants.baseUrl}/area",
          options: Options(
            headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
          ),
        )
        .then((response) {
          if (response.statusCode == 200) {
            return response;
          }
        })
        .onError((DioError error, stackTrace) {
          return CheckExceptions.response(error.response!);
        });

    return response;
  }

  dynamic getCarpets() async {
    String? token = prefsOperator.getUserBearerToken();

    final response = await dio
        .get(
          "${Constants.baseUrl}/carp-types",
          options: Options(
            headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
          ),
        )
        .then((response) {
          if (response.statusCode == 200) {
            return response;
          }
        })
        .onError((DioError error, stackTrace) {
          return CheckExceptions.response(error.response!);
        });

    return response;
  }

  dynamic submitOrder(String jsonData) async {
    String? token = prefsOperator.getUserBearerToken();

    print(jsonData);

    final response = await dio
        .post(
          "${Constants.baseUrl}/orders",
          data: jsonData,
          options: Options(
            headers: {
              "Accept": "application/json",
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
          ),
        )
        .then((response) {
          if (response.statusCode == 200 || response.statusCode == 201) {
            return response;
          }
        })
        .onError((DioError error, stackTrace) {
          return CheckExceptions.response(error.response!);
        });

    return response;
  }

  dynamic deliverOrder(int orderId) async {
    String? token = prefsOperator.getUserBearerToken();

    final response = await dio
        .post(
          "${Constants.baseUrl}/orders/$orderId/deliver",
          options: Options(
            headers: {
              "Accept": "application/json",
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
          ),
        )
        .then((response) {
          if (response.statusCode == 200) {
            return response;
          }
        })
        .onError((DioError error, stackTrace) {
          return CheckExceptions.response(error.response!);
        });

    return response;
  }

  dynamic getOrderDetail(int orderId) async {
    String? token = prefsOperator.getUserBearerToken();

    print("درخواست جزئیات سفارش: ${Constants.baseUrl}/orders/$orderId");

    final response = await dio
        .get(
          "${Constants.baseUrl}/orders/$orderId",
          options: Options(
            headers: {
              "Accept": "application/json",
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
          ),
        )
        .then((response) {
          if (response.statusCode == 200) {
            return response;
          }
        })
        .onError((DioError error, stackTrace) {
          return CheckExceptions.response(error.response!);
        });

    return response;
  }
}
