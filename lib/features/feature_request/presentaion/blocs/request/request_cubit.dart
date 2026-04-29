import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:flutter/foundation.dart';

import '../../../../../common/recources/data_state.dart';
import '../../../data/models/requests_model.dart';
import '../../../domain/repositories/request_repository.dart';
import '../../../../../core/utils/network_info.dart';
import '../../../../../locator.dart';

part 'request_state.dart';
part 'request_data_status.dart';

class RequestCubit extends Cubit<RequestState> {
  final RequestRepository requestRepository;
  final NetworkInfo _networkInfo;
  StreamSubscription? _requestsSubscription;
  StreamSubscription? _connectivitySubscription;
  String? _lastCustomerName;
  String? _lastDate;
  String? _lastStatus;
  bool _isOnline = true;

  RequestCubit(this.requestRepository)
    : _networkInfo = locator<NetworkInfo>(),
      super(RequestState(requestDataStatus: RequestDataInitial())) {
    // بررسی وضعیت اتصال به اینترنت و شنیدن تغییرات آن
    _checkConnectivity();

    // در وضعیت آفلاین، به دیتابیس محلی گوش می‌دهیم
    _updateLocalListener();
  }

  // بررسی وضعیت اتصال و شنیدن تغییرات آن
  Future<void> _checkConnectivity() async {
    // بررسی اولیه وضعیت اتصال
    _isOnline = await _networkInfo.isConnected;

    // شنیدن تغییرات وضعیت اتصال
    _connectivitySubscription = _networkInfo.onConnectionChange.listen((
      isConnected,
    ) {
      _isOnline = isConnected;
      debugPrint('وضعیت اتصال: ${_isOnline ? 'آنلاین' : 'آفلاین'}');

      // به‌روزرسانی شنونده دیتابیس محلی بر اساس وضعیت اتصال
      _updateLocalListener();
    });
  }

  // به‌روزرسانی شنونده دیتابیس محلی بر اساس وضعیت اتصال
  void _updateLocalListener() {
    // فقط در حالت آفلاین به دیتابیس محلی گوش می‌دهیم
    if (!_isOnline) {
      _listenToLocalRequests();
    } else {
      // در حالت آنلاین، شنونده دیتابیس محلی را لغو می‌کنیم
      _requestsSubscription?.cancel();
      _requestsSubscription = null;
    }
  }

  /// شنیدن تغییرات دیتابیس محلی و به‌روزرسانی وضعیت بلاک
  void _listenToLocalRequests() {
    _requestsSubscription?.cancel();
    _requestsSubscription = requestRepository
        .watchRequests(customerName: _lastCustomerName, getDate: _lastDate)
        .listen((requests) {
          if (requests.isNotEmpty) {
            debugPrint('داده‌های محلی دریافت شد: ${requests.length} درخواست');
            // ساخت مدل مشابه API
            final requestsModel = RequestsModel(
              currentPage: 1,
              data: requests,
              firstPageUrl: '',
              from: 1,
              lastPage: 1,
              lastPageUrl: '',
              prevPageUrl: '',
              links: [],
              nextPageUrl: null,
              perPage: requests.length,
              path: '',
              to: requests.length,
              total: requests.length,
            );

            emit(
              state.copyWith(
                newRequestDataStatus: RequestDataCompleted(requestsModel),
              ),
            );
          } else {
            debugPrint('دیتابیس محلی خالی است');
            emit(
              state.copyWith(
                newRequestDataStatus: RequestDataCompleted(
                  RequestsModel(
                    currentPage: 1,
                    data: [],
                    firstPageUrl: '',
                    from: 1,
                    lastPage: 1,
                    lastPageUrl: '',
                    prevPageUrl: '',
                    links: [],
                    nextPageUrl: null,
                    perPage: 0,
                    path: '',
                    to: 0,
                    total: 0,
                  ),
                ),
              ),
            );
          }
        });
  }

  /// دریافت درخواست‌ها با پشتیبانی آفلاین
  void getRequests(
    pageNumber,
    requestId,
    date,
    customer_name,
    status, {
    String? latitude,
    String? longitude,
  }) async {
    if (pageNumber == 1) {
      // ذخیره پارامترهای فیلتر برای استفاده در استریم محلی
      _lastCustomerName = customer_name;
      _lastDate = date;
      _lastStatus = status;

      // فقط در حالت آفلاین، شنونده دیتابیس محلی را به‌روزرسانی می‌کنیم
      if (!_isOnline) {
        _listenToLocalRequests();
      }
    }

    // برای همه صفحات باید وضعیت به RequestDataLoading تغییر کند
    emit(state.copyWith(newRequestDataStatus: RequestDataLoading()));

    DataState dataState = await requestRepository.getRequestes(
      pageNumber,
      requestId,
      date,
      customer_name,
      status,
      latitude: latitude,
      longitude: longitude,
    );

    if (dataState is DataSuccess) {
      final RequestsModel response = dataState.data;
      emit(
        state.copyWith(newRequestDataStatus: RequestDataCompleted(response)),
      );
    } else if (dataState is DataFailed) {
      emit(
        state.copyWith(
          newRequestDataStatus: RequestDataError(dataState.error!),
        ),
      );
    } else {
      emit(state.copyWith(newRequestDataStatus: RequestDataInitial()));
    }
  }

  /// همگام‌سازی داده‌های آفلاین با سرور
  Future<void> syncPendingChanges() async {
    await requestRepository.syncPendingChanges();
  }

  @override
  Future<void> close() {
    _requestsSubscription?.cancel();
    _connectivitySubscription?.cancel();
    return super.close();
  }
}
