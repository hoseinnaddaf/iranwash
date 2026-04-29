import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:iranwash/common/recources/data_state.dart';
import 'package:iranwash/core/utils/network_info.dart';
import 'package:iranwash/features/feature_order/data/model/order_detail_model.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order_detail/order_detail_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order_detail/order_detail_state.dart';
import 'package:iranwash/locator.dart';

class OrderDetailCubit extends Cubit<OrderDetailState> {
  final OrderRepository _repository;
  final NetworkInfo _networkInfo;

  OrderDetailCubit(this._repository)
    : _networkInfo = locator(),
      super(OrderDetailState(orderDetailDataStatus: OrderDetailDataInitial()));

  Future<void> getOrderDetail(int orderId) async {
    try {
      emit(state.copyWith(newOrderDetailDataStatus: OrderDetailDataLoading()));

      // بررسی اتصال به اینترنت
      final bool isConnected = await _networkInfo.isConnected;

      if (!isConnected) {
        emit(
          state.copyWith(
            newOrderDetailDataStatus: OrderDetailDataError(
              "برای مشاهده جزئیات سفارش نیاز به اتصال اینترنت است",
            ),
          ),
        );
        return;
      }

      // دریافت جزئیات سفارش از سرور
      DataState dataState = await _repository.getOrderDetail(orderId);

      if (dataState is DataSuccess) {
        final OrderDetailModel response = dataState.data;
        emit(
          state.copyWith(
            newOrderDetailDataStatus: OrderDetailDataCompleted(response),
          ),
        );
      } else if (dataState is DataFailed) {
        emit(
          state.copyWith(
            newOrderDetailDataStatus: OrderDetailDataError(dataState.error!),
          ),
        );
      } else {
        emit(
          state.copyWith(newOrderDetailDataStatus: OrderDetailDataInitial()),
        );
      }
    } catch (e) {
      debugPrint('خطا در دریافت جزئیات سفارش: $e');
      emit(
        state.copyWith(
          newOrderDetailDataStatus: OrderDetailDataError(
            "خطا در دریافت جزئیات سفارش. لطفا دوباره تلاش کنید.",
          ),
        ),
      );
    }
  }
}
