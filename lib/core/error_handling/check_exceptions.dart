
import 'package:dio/dio.dart';
import '../../common/recources/data_state.dart';
import 'app_exception.dart';

class CheckExceptions {

  static dynamic response(Response response) {

    print("status code : ${response.statusCode}") ;

    switch (response.statusCode) {
      case 0:
        return getError(NoInternetException());
      case 200:
        return response;
      case 400:
        return getError(BadRequestException(response: response));
      case 401:
        return getError(UnauthorisedException());
      case 403:
        return response;
      case 404:
        return getError(NotFoundException());
      case 422:
        return response;
      case 500:
        return getError(ServerException());
      default:
        return getError(FetchDataException(message: "${response.statusCode}fetch exception"));
    }
  }



  static dynamic getError(AppException appException) async {
    switch (appException.runtimeType) {
      /// return error came from server
      case BadRequestException:
        return appException.message;

      case NotFoundException:
        return appException.message;
      /// get refresh token and call api again
      case UnauthorisedException:
        return appException.message;

      /// server error
      case ServerException:
        return appException.message;

      /// dio or timeout and etc error
      case FetchDataException:
        return appException.message;
      case NoInternetException:
        return appException.message;
    }
  }
}