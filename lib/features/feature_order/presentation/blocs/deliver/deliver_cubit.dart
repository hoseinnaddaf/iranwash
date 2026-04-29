import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/deliver/deliver_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/deliver/deliver_state.dart';

import '../../../../../common/recources/data_state.dart';
import '../../../domain/repository/order_repository.dart';

class DeliverCubit extends Cubit<DeliverState> {
  final OrderRepository _repository;

  DeliverCubit(this._repository)
    : super(DeliverState(deliverDataStatus: DeliverDataInitial()));

  void deliverOrder(int orderId) async {
    emit(state.copyWith(deliverDataStatus: DeliverDataLoading()));

    DataState dataState = await _repository.deliverOrder(orderId);

    if (dataState is DataSuccess) {
      emit(
        state.copyWith(deliverDataStatus: DeliverDataCompleted(dataState.data)),
      );
    } else if (dataState is DataFailed) {
      emit(
        state.copyWith(deliverDataStatus: DeliverDataError(dataState.error!)),
      );
    } else if (dataState is DataFailedValidation) {
      emit(
        state.copyWith(
          deliverDataStatus: DeliverDataValidationError(dataState.error),
        ),
      );
    } else {
      emit(state.copyWith(deliverDataStatus: DeliverDataInitial()));
    }
  }
}
