import 'package:iranwash/features/feature_order/presentation/blocs/deliver/deliver_data_status.dart';

class DeliverState {
  final DeliverDataStatus deliverDataStatus;

  DeliverState({required this.deliverDataStatus});

  DeliverState copyWith({DeliverDataStatus? deliverDataStatus}) {
    return DeliverState(
      deliverDataStatus: deliverDataStatus ?? this.deliverDataStatus,
    );
  }
}
