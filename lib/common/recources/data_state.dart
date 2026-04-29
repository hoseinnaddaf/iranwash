

abstract class DataState<T>{
  final T? data;
  final String? error;

  const DataState(this.data, this.error );
}

class DataSuccess<T> extends DataState<T>{
  const DataSuccess(T data) : super(data, null);
}

class DataFailed<T> extends DataState<T>{
  const DataFailed(String error) : super(null, error );
}

class DataFailedValidation<T> extends DataState<T>{
  DataFailedValidation(T data) : super(data, null);
}

class DataFailedAuth<T> extends DataState<T>{
  const DataFailedAuth(String error) : super(null, error );
}

