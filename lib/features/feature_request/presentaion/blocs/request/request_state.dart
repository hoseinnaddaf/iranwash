part of 'request_cubit.dart';

class RequestState {
  RequestDataStatus requestDataStatus;


  RequestState({
    required this.requestDataStatus,
  });

  RequestState copyWith({
    RequestDataStatus? newRequestDataStatus,
  }) {
    return RequestState(
      requestDataStatus: newRequestDataStatus ?? requestDataStatus,

    );
  }
}
