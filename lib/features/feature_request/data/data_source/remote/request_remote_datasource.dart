import 'package:dio/dio.dart';
import '../../../../../config/constants.dart';
import '../../../../../core/utils/prefs_operator.dart';
import '../../../../../locator.dart';
import '../../../../../core/error_handling/check_exceptions.dart';

/// کلاس دسترسی به داده‌های درخواست‌ها از سرور
class RequestRemoteDataSource {
  final Dio dio;
  final PrefsOperator prefsOperator = locator();

  RequestRemoteDataSource(this.dio);

  /// دریافت لیست درخواست‌ها از سرور
  Future<Response> getRequests(
    int? pageNumber,
    String? requestId,
    String? date,
    String? customerName,
    String? status, {
    String? latitude,
    String? longitude,
  }) async {
    Map<String, dynamic> queryParameters = {'page': pageNumber};

    if (requestId != null && requestId.isNotEmpty) {
      queryParameters['id'] = requestId;
    } else {
      queryParameters['id'] = '';
    }

    if (date != null && date.isNotEmpty) {
      queryParameters['get_date'] = date;
    } else {
      queryParameters['get_date'] = '';
    }

    if (customerName != null && customerName.isNotEmpty) {
      queryParameters['search'] = customerName;
    } else {
      queryParameters['search'] = '';
    }

    if (status != null && status.isNotEmpty) {
      queryParameters['status'] = status;
    } else {
      queryParameters['status'] = '';
    }

    // اضافه کردن موقعیت مکانی به پارامترهای درخواست
    if (latitude != null && longitude != null) {
      queryParameters['latitude'] = latitude;
      queryParameters['longitude'] = longitude;
    }

    // دریافت توکن کاربر
    String? token = prefsOperator.getUserBearerToken();

    final response = await dio
        .get(
          '${Constants.baseUrl}/requests',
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
          return response;
        })
        .onError((DioException error, stackTrace) {
          return error.response ??
              Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 500,
                statusMessage: error.message,
              );
        });

    return response;
  }
}
