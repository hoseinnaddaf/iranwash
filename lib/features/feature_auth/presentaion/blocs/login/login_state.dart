part of 'login_cubit.dart';


class LoginState {

  LoginDataStatus authDataStatus ;

  LoginState({required this.authDataStatus});


  LoginState copyWith({ LoginDataStatus? newAuthDataStatus }){
    return LoginState(authDataStatus: newAuthDataStatus ?? authDataStatus) ;
  }
}

