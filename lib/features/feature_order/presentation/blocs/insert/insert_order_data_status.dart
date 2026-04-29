import 'package:iranwash/features/feature_order/data/model/insert_order_validation_model.dart';
import 'package:iranwash/features/feature_order/data/model/order_response.dart';

abstract class InsertOrderDataStatus {}

class InsertOrderDataInitial extends InsertOrderDataStatus {}

class InsertOrderDataLoading extends InsertOrderDataStatus {}

class InsertOrderDataCompleted extends InsertOrderDataStatus {
  final OrderResponse response;

  InsertOrderDataCompleted(this.response);
}

class InsertOrderDataError extends InsertOrderDataStatus {
  final String error;

  InsertOrderDataError(this.error);
}



class InsertOrderDataValidationError extends InsertOrderDataStatus {
  final InsertOrderValidationModel error;

  InsertOrderDataValidationError(this.error);
}