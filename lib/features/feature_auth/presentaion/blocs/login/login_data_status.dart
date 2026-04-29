part of 'login_cubit.dart';




@immutable
abstract class LoginDataStatus {}

class LoginDataInitial extends LoginDataStatus{}

class LoginDataLoading extends LoginDataStatus{}

class LoginDataCompleted extends LoginDataStatus{

  final LoginResponse response ;
  LoginDataCompleted(this.response) ;
}

class LoginDataValidationError extends LoginDataStatus{
 // final LoginValidationModel errorMessages ;
  final String errorMessages ;
  LoginDataValidationError(this.errorMessages) ;
}
class LoginDataError extends LoginDataStatus{

  final String error;
  LoginDataError(this.error) ;

}

