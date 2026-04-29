import 'package:iranwash/features/feature_customer/data/models/customers_model.dart';

abstract class CustomerDataStatus {}

class CustomerDataInitial extends CustomerDataStatus {}

class CustomerDataLoading extends CustomerDataStatus {}

class CustomerDataCompleted extends CustomerDataStatus {
  final CustomersModel response;

  CustomerDataCompleted(this.response);
}

class CustomerDataError extends CustomerDataStatus {
  final String error;

  CustomerDataError(this.error);
}
