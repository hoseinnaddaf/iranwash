import 'package:iranwash/features/feature_order/data/model/order_deliver_response.dart';
import 'package:iranwash/features/feature_order/data/model/order_response.dart';

abstract class DeliverDataStatus {}

// Initial status
class DeliverDataInitial extends DeliverDataStatus {}

// Loading status
class DeliverDataLoading extends DeliverDataStatus {}

// Completed status with successful response
class DeliverDataCompleted extends DeliverDataStatus {
  final OrderDeliverResponse response;
  DeliverDataCompleted(this.response);
}

// Error status
class DeliverDataError extends DeliverDataStatus {
  final String error;
  DeliverDataError(this.error);
}

// Validation error status
class DeliverDataValidationError extends DeliverDataStatus {
  final dynamic error;
  DeliverDataValidationError(this.error);
}
