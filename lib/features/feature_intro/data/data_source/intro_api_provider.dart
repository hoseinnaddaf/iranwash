

import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:iranwash/core/utils/util_functions.dart';

import '../../../../config/constants.dart';
import '../../../../core/error_handling/check_exceptions.dart';


class IntroApiProvider{

  Dio dio ;

  IntroApiProvider(this.dio);

  dynamic getData() async
  {

    log("${Constants.baseUrl}/check_connection") ;

    final response = await dio.get(
        "${Constants.baseUrl}/check_connection" ,

    ).onError((DioException error, stackTrace){

      return  error.response ?? UtilFunctions.getErrorResponse(error) ;
    });

    // print(response.data.toString());

     log(response.toString()) ;

    return response ;

  }

}