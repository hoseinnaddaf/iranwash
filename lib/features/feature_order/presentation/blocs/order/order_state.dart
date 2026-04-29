import 'package:iranwash/features/feature_order/presentation/blocs/order/order_data_status.dart';

class OrderState {
  final OrderDataStatus orderDataStatus;

  OrderState({required this.orderDataStatus});

  OrderState copyWith({OrderDataStatus? newOrderDataStatus}) {
    return OrderState(orderDataStatus: newOrderDataStatus ?? orderDataStatus);
  }
}
