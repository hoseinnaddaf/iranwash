import 'package:iranwash/features/feature_order/presentation/blocs/insert/insert_order_data_status.dart';

class InsertOrderState {
  final InsertOrderDataStatus insertOrderDataStatus;

  InsertOrderState({required this.insertOrderDataStatus});

  InsertOrderState copyWith({InsertOrderDataStatus? newInsertOrderDataStatus}) {
    return InsertOrderState(
      insertOrderDataStatus: newInsertOrderDataStatus ?? insertOrderDataStatus,
    );
  }
}
