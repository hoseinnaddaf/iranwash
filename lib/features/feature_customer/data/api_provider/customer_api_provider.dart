import 'package:dio/dio.dart';
import 'package:iranwash/features/feature_customer/data/models/customers_model.dart';

import '../../../../config/constants.dart';
import '../../../../core/error_handling/check_exceptions.dart';
import '../../../../core/utils/prefs_operator.dart';
import '../../../../locator.dart';

class CustomerApiProvider {
  Dio dio;
  PrefsOperator prefsOperator = locator();

  CustomerApiProvider(this.dio);

  dynamic getCustomers(pageNumber, customerId, name, family, mobile) async {
    String? token = prefsOperator.getUserBearerToken();

    final response = await dio
        .get(
          "${Constants.baseUrl}/customers",
          queryParameters: {
            'page': pageNumber,
            'id': customerId,
            'name': name,
            'family': family,
            'mobile': mobile,
          },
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

    //  log(response.toString()) ;

    return response;
  }
}
