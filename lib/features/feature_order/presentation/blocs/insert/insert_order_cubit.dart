import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/features/feature_order/data/model/order_request.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/insert/insert_order_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/insert/insert_order_state.dart';

import '../../../../../common/recources/data_state.dart';

class InsertOrderCubit extends Cubit<InsertOrderState> {
  final OrderRepository _repository;

  InsertOrderCubit(this._repository)
    : super(InsertOrderState(insertOrderDataStatus: InsertOrderDataInitial()));

  void submitOrder() async {



    final loadingState = state.copyWith(
      newInsertOrderDataStatus: InsertOrderDataLoading(),
    );

    emit(loadingState);

    final orderRequest = OrderRequest();
    final jsonData = orderRequest.toJsonString();


    DataState dataState = await _repository.submitOrder(jsonData);


    if (dataState is DataSuccess) {

      final completedState = state.copyWith(
        newInsertOrderDataStatus: InsertOrderDataCompleted(dataState.data),
      );

      emit(completedState);

      orderRequest.reset();
    } else if (dataState is DataFailedValidation) {

      final validationErrorState = state.copyWith(
        newInsertOrderDataStatus: InsertOrderDataValidationError(
          dataState.data,
        ),
      );

      emit(validationErrorState);
    } else if (dataState is DataFailed) {

      final errorState = state.copyWith(
        newInsertOrderDataStatus: InsertOrderDataError(dataState.error!),
      );

      emit(errorState);
    } else {
      final initialState = state.copyWith(
        newInsertOrderDataStatus: InsertOrderDataInitial(),
      );

      emit(initialState);
    }
  }
}
