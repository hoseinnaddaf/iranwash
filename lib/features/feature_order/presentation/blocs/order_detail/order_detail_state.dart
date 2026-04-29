import 'package:iranwash/features/feature_order/presentation/blocs/order_detail/order_detail_data_status.dart';

class OrderDetailState {
  final OrderDetailDataStatus orderDetailDataStatus;

  OrderDetailState({required this.orderDetailDataStatus});

  OrderDetailState copyWith({OrderDetailDataStatus? newOrderDetailDataStatus}) {
    return OrderDetailState(
      orderDetailDataStatus: newOrderDetailDataStatus ?? orderDetailDataStatus,
    );
  }
}
