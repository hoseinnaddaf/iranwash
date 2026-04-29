import 'package:dio/dio.dart';
import 'package:iranwash/core/utils/network_info.dart';
import 'package:iranwash/features/feature_request/data/data_source/local/request_local_datasource.dart';
import 'package:iranwash/features/feature_request/data/data_source/remote/request_remote_datasource.dart';
import 'package:iranwash/features/feature_request/data/models/requests_model.dart';
import 'package:flutter/foundation.dart';

import '../../../../common/recources/data_state.dart';
import '../../../../core/error_handling/app_exception.dart';
import '../../../../core/error_handling/check_exceptions.dart';

abstract class RequestRepositoryInterface {
  Future<DataState<RequestsModel>> getRequestes(
    int pageNumber,
    String? customerId,
    String? date,
    String? customer_name,
    String? status,
  );

  Stream<List<Datum>> watchRequests({String? customerName, String? getDate});
  Future<void> syncPendingChanges();
}

class RequestRepository extends RequestRepositoryInterface {
  final RequestRemoteDataSource remoteDataSource;
  final RequestLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  RequestRepository({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<DataState<RequestsModel>> getRequestes(
    int pageNumber,
    String? requestId,
    String? date,
    String? customer_name,
    String? status, {
    String? latitude,
    String? longitude,
  }) async {
    try {
      // بررسی دسترسی به اینترنت
      final bool isConnected = await networkInfo.isConnected;

      if (isConnected) {
        try {
          // حالت آنلاین: دریافت از سرور
          final Response response = await remoteDataSource.getRequests(
            pageNumber,
            requestId,
            date,
            customer_name,
            status,
            latitude: latitude,
            longitude: longitude,
          );

          // بررسی وضعیت پاسخ سرور
          if (response.statusCode == null) {
            debugPrint('خطا: پاسخ سرور حاوی کد وضعیت نیست');
            return DataFailed('خطا در ارتباط با سرور');
          }

          if (response.statusCode == 500) {
            debugPrint('خطای سرور: ${response.statusMessage}');
            // در صورت خطای سرور، از دیتابیس محلی استفاده می‌کنیم
            return await _getRequestsFromLocalDatabase(
              pageNumber,
              requestId,
              customer_name,
              date,
            );
          }

          if (response.statusCode == 200) {
            try {
              // بررسی اینکه آیا پاسخ سرور حاوی داده است
              if (response.data == null) {
                debugPrint('خطا: پاسخ سرور حاوی داده نیست');
                return DataFailed('خطا در پاسخ سرور: داده‌ای دریافت نشد');
              }

              final RequestsModel model = RequestsModel.fromJson(response.data);

              // ذخیره در دیتابیس محلی (همه درخواست‌ها)
              if (model.data.isNotEmpty) {
                try {
                  debugPrint(
                    'شروع ذخیره‌سازی ${model.data.length} درخواست در دیتابیس محلی',
                  );
                  await localDataSource.saveRequestsFromServer(model.data);
                  debugPrint(
                    'ذخیره‌سازی درخواست‌ها در دیتابیس محلی با موفقیت انجام شد',
                  );
                } catch (e) {
                  debugPrint('خطا در ذخیره درخواست‌ها در دیتابیس محلی: $e');
                  // حتی در صورت خطا در ذخیره‌سازی، داده‌ها را برمی‌گردانیم
                }
              }

              return DataSuccess(model);
            } catch (e) {
              debugPrint('خطا در تبدیل پاسخ سرور: $e');
              return DataFailed('خطا در پردازش پاسخ سرور: $e');
            }
          } else {
            return DataFailed(
              response.statusMessage?.toString() ?? 'خطای نامشخص',
            );
          }
        } catch (e) {
          debugPrint('خطا در ارتباط با سرور: $e');
          // در صورت خطا در ارتباط با سرور، از دیتابیس محلی استفاده می‌کنیم
          return await _getRequestsFromLocalDatabase(
            pageNumber,
            requestId,
            customer_name,
            date,
          );
        }
      } else {
        // حالت آفلاین: استفاده از دیتابیس محلی
        return await _getRequestsFromLocalDatabase(
          pageNumber,
          requestId,
          customer_name,
          date,
        );
      }
    } catch (e) {
      debugPrint('خطا در دریافت درخواست‌ها: $e');
      return DataFailed(e.toString());
    }
  }

  // استخراج منطق دریافت داده‌ها از دیتابیس محلی به یک متد جداگانه
  Future<DataState<RequestsModel>> _getRequestsFromLocalDatabase(
    int pageNumber,
    String? customerId,
    String? customerName,
    String? date,
  ) async {
    debugPrint('استفاده از دیتابیس محلی');

    // اگر صفحه اول نیست، در حالت آفلاین صفحه‌بندی نداریم و لیست خالی برمی‌گردانیم
    if (pageNumber > 1) {
      final emptyModel = RequestsModel(
        perPage: 0,
        data: [],
        lastPage: 1,
        prevPageUrl: "",
        firstPageUrl: "",
        path: "",
        total: 0,
        lastPageUrl: "",
        nextPageUrl: null,
        from: 0,
        links: [],
        to: 0,
        currentPage: pageNumber,
      );
      return DataSuccess(emptyModel);
    }

    try {
      // از استریم برای دریافت داده‌ها استفاده می‌کنیم
      final requests =
          await localDataSource
              .watchFilteredRequests(customerName: customerName, getDate: date)
              .first;

      final requestsModel = RequestsModel(
        perPage: requests.length,
        data: requests,
        lastPage: 1,
        prevPageUrl: "",
        firstPageUrl: "",
        path: "",
        total: requests.length,
        lastPageUrl: "",
        nextPageUrl: null,
        from: 1,
        links: [],
        to: requests.length,
        currentPage: pageNumber,
      );

      return DataSuccess(requestsModel);
    } catch (e) {
      debugPrint('خطا در دریافت داده‌ها از دیتابیس محلی: $e');
      return DataFailed('خطا در دریافت داده‌ها از دیتابیس محلی: $e');
    }
  }

  @override
  Stream<List<Datum>> watchRequests({String? customerName, String? getDate}) {
    // فقط در حالت آفلاین استفاده می‌شود
    return localDataSource.watchFilteredRequests(
      customerName: customerName,
      getDate: getDate,
    );
  }

  @override
  Future<void> syncPendingChanges() async {
    final pendingRequests = await localDataSource.getPendingSyncRequests();
    for (final request in pendingRequests) {
      try {
        // پیاده‌سازی ارسال تغییرات به سرور
        // ...

        // علامت‌گذاری به عنوان همگام‌سازی شده
        await localDataSource.markAsSynced(request.id);
      } catch (e) {
        debugPrint('خطا در همگام‌سازی درخواست ${request.id}: $e');
      }
    }
  }
}
