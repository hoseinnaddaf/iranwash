
import 'package:dio/dio.dart';


import '../../../../common/recources/data_state.dart';
import '../../../../core/error_handling/app_exception.dart';
import '../../../../core/error_handling/check_exceptions.dart';
import '../../data/data_source/home_api_provider.dart';

class HomeRepository{

  HomeApiProvider apiProvider ;

  HomeRepository(this.apiProvider);


}