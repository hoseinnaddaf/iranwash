part of 'request_cubit.dart';

@immutable
abstract class RequestDataStatus {}

class RequestDataInitial extends RequestDataStatus {}

class RequestDataLoading extends RequestDataStatus {}

class RequestDataCompleted extends RequestDataStatus {
  final RequestsModel response;
  RequestDataCompleted(this.response);
}

class RequestDataError extends RequestDataStatus {
  final String error;
  RequestDataError(this.error);
}
