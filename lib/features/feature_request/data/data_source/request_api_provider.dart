


import 'package:dio/dio.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';

import '../../../../config/constants.dart';
import '../../../../core/error_handling/check_exceptions.dart';
import '../../../../locator.dart';

class RequestApiProvider{

  Dio dio ;
  PrefsOperator prefsOperator =locator() ;

  RequestApiProvider(this.dio);

  dynamic getRequests( pageNumber ,  date  , customer_name ,  status ) async
  {

    String ? token =  prefsOperator.getUserBearerToken();


    final response = await dio.get(
        "${Constants.baseUrl}/requests" ,
        queryParameters: {
          'page': pageNumber,
          'get_date': date,
          'customer': customer_name,
          'status': status,

        },
        options: Options(headers: {
          "Content-Type": "application/json",
          "Authorization":
          "Bearer $token",
        })
    )
        .then((response) {
      if (response.statusCode == 200) {
        return response ;
      }
    })
        .onError((DioError error, stackTrace){

      return CheckExceptions.response(error.response!);
    });

    //  log(response.toString()) ;

    return response ;

  }



}