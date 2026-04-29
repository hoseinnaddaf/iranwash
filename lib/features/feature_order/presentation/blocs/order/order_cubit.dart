import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/features/feature_order/data/model/orders_model.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order/order_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order/order_state.dart';

import '../../../../../common/recources/data_state.dart';
import '../../../domain/repository/order_repository.dart';

class OrderCubit extends Cubit<OrderState> {
  final OrderRepository _repository;

  OrderCubit(this._repository)
    : super(OrderState(orderDataStatus: OrderDataInitial()));

  void getOrdersNew(
    pageNumber,
    orderId,
    date,
    customer_name, {
    String? latitude,
    String? longitude,
  }) async {
    emit(state.copyWith(newOrderDataStatus: OrderDataLoading()));

    DataState dataState = await _repository.getOrdersNew(
      pageNumber,
      orderId,
      date,
      customer_name,
      latitude: latitude,
      longitude: longitude,
    );

    if (dataState is DataSuccess) {
      final OrdersModel response = dataState.data;
      emit(state.copyWith(newOrderDataStatus: OrderDataCompleted(response)));
    } else if (dataState is DataFailed) {
      emit(
        state.copyWith(newOrderDataStatus: OrderDataError(dataState.error!)),
      );
    } else {
      emit(state.copyWith(newOrderDataStatus: OrderDataInitial()));
    }
  }

  void getOrdersReady(
    pageNumber,
    orderId,
    date,
    customer_name, {
    String? latitude,
    String? longitude,
  }) async {
    emit(state.copyWith(newOrderDataStatus: OrderDataLoading()));

    DataState dataState = await _repository.getOrdersReady(
      pageNumber,
      orderId,
      date,
      customer_name,
      latitude: latitude,
      longitude: longitude,
    );

    if (dataState is DataSuccess) {
      final OrdersModel response = dataState.data;
      emit(state.copyWith(newOrderDataStatus: OrderDataCompleted(response)));
    } else if (dataState is DataFailed) {
      emit(
        state.copyWith(newOrderDataStatus: OrderDataError(dataState.error!)),
      );
    } else {
      emit(state.copyWith(newOrderDataStatus: OrderDataInitial()));
    }
  }
}
