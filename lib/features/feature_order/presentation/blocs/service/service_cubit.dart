import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/features/feature_order/data/local_datasource/service_local_datasource.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/service/service_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/service/service_state.dart';
import 'package:iranwash/locator.dart';

import '../../../../../common/recources/data_state.dart';

class ServiceCubit extends Cubit<ServiceState> {
  final OrderRepository _repository;

  ServiceCubit(this._repository)
    : super(ServiceState(serviceDataStatus: ServiceDataInitial()));

  void getServices() async {
    emit(state.copyWith(newServiceDataStatus: ServiceDataLoading()));

    DataState dataState = await _repository.getServices();

    if (dataState is DataSuccess) {
      emit(
        state.copyWith(
          newServiceDataStatus: ServiceDataCompleted(dataState.data),
        ),
      );
    } else if (dataState is DataFailed) {
      emit(
        state.copyWith(
          newServiceDataStatus: ServiceDataError(dataState.error!),
        ),
      );
    } else {
      emit(state.copyWith(newServiceDataStatus: ServiceDataInitial()));
    }
  }

  /// دریافت خدمات فقط از دیتابیس محلی برای استفاده در صفحه ثبت سفارش آفلاین
  void getServicesFromLocalOnly() async {
    ServiceLocalDataSource serviceLocalDataSource = locator();

    emit(state.copyWith(newServiceDataStatus: ServiceDataLoading()));

    try {
      // Get data directly from local database
      final localServices = await serviceLocalDataSource.getAllServices();
      if (localServices.data.isNotEmpty) {
        emit(
          state.copyWith(
            newServiceDataStatus: ServiceDataCompleted(localServices),
          ),
        );
      } else {
        // If no data in local database, try to fetch from API once
        try {
          DataState dataState = await _repository.getServices();
          if (dataState is DataSuccess) {
            // Save to local database
            await serviceLocalDataSource.saveServices(dataState.data);
            emit(
              state.copyWith(
                newServiceDataStatus: ServiceDataCompleted(dataState.data),
              ),
            );
          } else {
            emit(
              state.copyWith(
                newServiceDataStatus: ServiceDataError(
                  'No service data available in local database',
                ),
              ),
            );
          }
        } catch (e) {
          emit(
            state.copyWith(
              newServiceDataStatus: ServiceDataError(
                'No service data available and could not connect to server',
              ),
            ),
          );
        }
      }
    } catch (e) {
      emit(
        state.copyWith(newServiceDataStatus: ServiceDataError(e.toString())),
      );
    }
  }
}
