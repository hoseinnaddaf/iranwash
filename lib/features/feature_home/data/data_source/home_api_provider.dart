


import 'package:dio/dio.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';

import '../../../../locator.dart';

class HomeApiProvider{

  Dio dio ;
  PrefsOperator prefsOperator =locator() ;

  HomeApiProvider(this.dio);



}