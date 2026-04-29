import 'dart:io';


import '../../data/data_source/intro_api_provider.dart';



class SplashRepository{

  IntroApiProvider apiProvider ;

  SplashRepository(this.apiProvider);


  Future<bool> checkConnectivity() async{

    sleep(Duration(microseconds: 300)) ;
    return true ;

   /* try{

      Response response = await apiProvider.getData() ;

      if(response.statusCode == 200) {

         final SplashResponse model = SplashResponse.fromJson(response.data);

        return true;
      }
      else
        return false ;

    }on AppException catch( e){
     return false ;
    }
*/
  }
}