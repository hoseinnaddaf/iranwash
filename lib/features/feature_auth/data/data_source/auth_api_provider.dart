

import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:iranwash/core/utils/util_functions.dart';

import '../../../../config/constants.dart';


class AuthApiProvider{

  Dio dio ;

  AuthApiProvider(this.dio);

  dynamic checkLogin(username , password ) async
  {


    final response = await dio.post(
      "${Constants.baseUrl}/login" ,
         data: FormData.fromMap({
           'username':username ,
           'password':password
         }) ,
    )
    .then((response) {
      if (response.statusCode == 200) {
        return response ;
      }
    })
    .onError((DioException error, stackTrace){
      return  (error.response!= null) ?  error.response : UtilFunctions.getErrorResponse(error) ;
    });





    return response ;

  }

}