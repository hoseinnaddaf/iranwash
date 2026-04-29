





import 'package:dio/dio.dart';

import '../../../../common/recources/data_state.dart';
import '../../../../core/error_handling/app_exception.dart';
import '../../../../core/error_handling/check_exceptions.dart';
import '../../data/data_source/auth_api_provider.dart';
import '../../data/models/login_error_model.dart';
import '../../data/models/login_response.dart';
import '../../data/models/login_validation_model.dart';


class AuthRepository{

  AuthApiProvider apiProvider ;

  AuthRepository(this.apiProvider);

  Future<DataState> checkLogin(username , password) async{

     Response response = await apiProvider.checkLogin(username , password) ;

      try{
         if(response.statusCode ==200) {
           final LoginResponse model = LoginResponse.fromJson(
               response.data);
           return DataSuccess(model);
         }//400
         else if(response.statusCode==422)
         {
             final LoginValidationModel validationModel = LoginValidationModel.fromJson(response.data);
             return DataFailedValidation(validationModel);
         }
         else if(response.statusCode==401)
         {
           final LoginErrorModel model = LoginErrorModel.fromJson(response.data);
           return DataFailed(model.message);
         }
         else
           {
             final result = await CheckExceptions.response(response);
             return DataFailed(result.toString());
           }


   }on AppException catch( e){
        final result = await CheckExceptions.getError(e);
        return DataFailed(result.toString());
    }

  }




}