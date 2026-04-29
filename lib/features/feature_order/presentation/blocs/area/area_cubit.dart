import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/features/feature_order/data/model/area_model.dart';
import 'package:iranwash/features/feature_order/domain/repository/order_repository.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_data_status.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_state.dart';
import 'package:iranwash/locator.dart';

import '../../../../../common/recources/data_state.dart';
import '../../../../../core/utils/network_info.dart';
import '../../../data/local_datasource/area_local_datasource.dart';

class AreaCubit extends Cubit<AreaState> {
  final OrderRepository _repository;

  AreaCubit(this._repository)
    : super(AreaState(areaDataStatus: AreaDataInitial()));

  void getAreas() async {
    NetworkInfo networkInfo = locator();
    AreaLocalDataSource areaLocalDataSource = locator();

    emit(state.copyWith(newAreaDataStatus: AreaDataLoading()));

    try {
      // Check network connectivity
      final isConnected = await networkInfo.isConnected;

      if (isConnected) {
        // Try to get data from API
        DataState dataState = await _repository.getAreas();

        if (dataState is DataSuccess) {
          // Save to local database
          await areaLocalDataSource.saveAreas(dataState.data);
          emit(
            state.copyWith(
              newAreaDataStatus: AreaDataCompleted(dataState.data),
            ),
          );
        } else if (dataState is DataFailed) {
          // If API fails, try to get from local database
          final localAreas = await locator<AreaLocalDataSource>().getAllAreas();
          if (localAreas.data.isNotEmpty) {
            emit(
              state.copyWith(newAreaDataStatus: AreaDataCompleted(localAreas)),
            );
          } else {
            emit(
              state.copyWith(
                newAreaDataStatus: AreaDataError(dataState.error!),
              ),
            );
          }
        }
      } else {
        // If offline, get from local database
        final localAreas = await locator<AreaLocalDataSource>().getAllAreas();
        if (localAreas.data.isNotEmpty) {
          emit(
            state.copyWith(newAreaDataStatus: AreaDataCompleted(localAreas)),
          );
        } else {
          emit(
            state.copyWith(
              newAreaDataStatus: AreaDataError(
                'No internet connection and no local data available',
              ),
            ),
          );
        }
      }
    } catch (e) {
      emit(state.copyWith(newAreaDataStatus: AreaDataError(e.toString())));
    }
  }

  /// دریافت مناطق فقط از دیتابیس محلی برای استفاده در صفحه ثبت سفارش آفلاین
  void getAreasFromLocalOnly() async {
    AreaLocalDataSource areaLocalDataSource = locator();

    emit(state.copyWith(newAreaDataStatus: AreaDataLoading()));

    try {
      // Get data directly from local database without trying API
      final localAreas = await areaLocalDataSource.getAllAreas();
      if (localAreas.data.isNotEmpty) {
        emit(state.copyWith(newAreaDataStatus: AreaDataCompleted(localAreas)));
      } else {
        // If no data in local database, try to fetch from API once
        try {
          DataState dataState = await _repository.getAreas();
          if (dataState is DataSuccess) {
            // Save to local database with cleanFirst=false to avoid losing any existing data
            await areaLocalDataSource.saveAreas(
              dataState.data,
              cleanFirst: false,
            );
            emit(
              state.copyWith(
                newAreaDataStatus: AreaDataCompleted(dataState.data),
              ),
            );
          } else {
            emit(
              state.copyWith(
                newAreaDataStatus: AreaDataError(
                  'No data available in local database',
                ),
              ),
            );
          }
        } catch (e) {
          emit(
            state.copyWith(
              newAreaDataStatus: AreaDataError(
                'No data available and could not connect to server',
              ),
            ),
          );
        }
      }
    } catch (e) {
      emit(state.copyWith(newAreaDataStatus: AreaDataError(e.toString())));
    }
  }
}
