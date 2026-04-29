import 'package:iranwash/features/feature_order/data/model/order_detail_model.dart';

abstract class OrderDetailDataStatus {}

class OrderDetailDataInitial extends OrderDetailDataStatus {}

class OrderDetailDataLoading extends OrderDetailDataStatus {}

class OrderDetailDataCompleted extends OrderDetailDataStatus {
  final OrderDetailModel response;

  OrderDetailDataCompleted(this.response);
}

class OrderDetailDataError extends OrderDetailDataStatus {
  final String error;

  OrderDetailDataError(this.error);
}
