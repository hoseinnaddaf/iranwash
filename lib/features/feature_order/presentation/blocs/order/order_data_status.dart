import 'package:iranwash/features/feature_order/data/model/orders_model.dart';

abstract class OrderDataStatus {}

class OrderDataInitial extends OrderDataStatus {}

class OrderDataLoading extends OrderDataStatus {}

class OrderDataCompleted extends OrderDataStatus {
  final OrdersModel response;

  OrderDataCompleted(this.response);
}

class OrderDataError extends OrderDataStatus {
  final String error;

  OrderDataError(this.error);
}
