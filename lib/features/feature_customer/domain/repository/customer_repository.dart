import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:iranwash/core/utils/network_info.dart';
import 'package:iranwash/features/feature_customer/data/api_provider/customer_api_provider.dart';
import 'package:iranwash/features/feature_customer/data/local_datasource/customer_local_datasource.dart';
import 'package:iranwash/features/feature_customer/data/models/customers_model.dart';

import '../../../../common/recources/data_state.dart';
import '../../../../core/error_handling/app_exception.dart';
import '../../../../core/error_handling/check_exceptions.dart';

class CustomerRepository {
  final CustomerApiProvider apiProvider;
  final CustomerLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  CustomerRepository(this.apiProvider, this.localDataSource, this.networkInfo);

  Future<DataState<CustomersModel>> getCustomers(
    int pageNumber,
    String? customerId,
    String? name,
    String? family,
    String? mobile,
  ) async {
    try {
      // بررسی دسترسی به اینترنت
      final bool isConnected = await networkInfo.isConnected;
      debugPrint('وضعیت اتصال: ${isConnected ? 'آنلاین' : 'آفلاین'}');

      if (isConnected) {
        try {
          // حالت آنلاین: دریافت از سرور
          debugPrint('درخواست اطلاعات از سرور...');
          final Response response = await apiProvider.getCustomers(
            pageNumber,
            customerId,
            name,
            family,
            mobile,
          );

          // بررسی وضعیت پاسخ سرور
          if (response.statusCode == 200) {
            debugPrint('پاسخ موفق از سرور دریافت شد');

            // بررسی اینکه response.data null نباشد
            if (response.data == null) {
              debugPrint('پاسخ سرور خالی است');
              return _getCustomersFromLocalDatabase(
                customerId,
                name,
                family,
                mobile,
              );
            }

            final CustomersModel model = CustomersModel.fromJson(response.data);
            debugPrint('تعداد مشتریان دریافتی از سرور: ${model.data.length}');

            // ذخیره در دیتابیس محلی (همه داده‌ها)
            if (model.data.isNotEmpty) {
              try {
                debugPrint(
                  'شروع ذخیره‌سازی ${model.data.length} مشتری در دیتابیس محلی',
                );
                await localDataSource.saveCustomersFromServer(model.data);
                debugPrint(
                  'ذخیره‌سازی مشتریان در دیتابیس محلی با موفقیت انجام شد',
                );
              } catch (e) {
                debugPrint('خطا در ذخیره مشتریان در دیتابیس محلی: $e');
                // حتی در صورت خطا در ذخیره‌سازی، داده‌ها را برمی‌گردانیم
              }
            }

            return DataSuccess(model);
          } else {
            debugPrint('خطای سرور: ${response.statusMessage}');
            return DataFailed(
              response.statusMessage?.toString() ?? 'خطای نامشخص',
            );
          }
        } catch (e) {
          debugPrint('خطا در ارتباط با سرور: $e');
          // در صورت خطا در ارتباط با سرور، از دیتابیس محلی استفاده می‌کنیم
          debugPrint('استفاده از دیتابیس محلی');
          return _getCustomersFromLocalDatabase(
            customerId,
            name,
            family,
            mobile,
          );
        }
      } else {
        // حالت آفلاین: استفاده از دیتابیس محلی
        debugPrint('حالت آفلاین: استفاده از دیتابیس محلی');
        return _getCustomersFromLocalDatabase(customerId, name, family, mobile);
      }
    } catch (e) {
      debugPrint('خطا در دریافت مشتریان: $e');
      return DataFailed(e.toString());
    }
  }

  // استخراج منطق دریافت داده‌ها از دیتابیس محلی به یک متد جداگانه
  Future<DataState<CustomersModel>> _getCustomersFromLocalDatabase(
    String? customerId,
    String? name,
    String? family,
    String? mobile,
  ) async {
    debugPrint('استفاده از دیتابیس محلی برای دریافت مشتریان');

    try {
      // از استریم برای دریافت داده‌ها استفاده می‌کنیم
      final customers = await localDataSource.watchAllCustomers().first;

      debugPrint('تعداد مشتریان در دیتابیس محلی: ${customers.length}');
      if (customers.isNotEmpty) {
        debugPrint(
          'نمونه اولین مشتری: ID=${customers.first.id}, نام=${customers.first.fullName}',
        );
      } else {
        debugPrint('هیچ مشتری در دیتابیس محلی یافت نشد!');
      }

      final customersModel = CustomersModel(
        perPage: customers.length,
        data: customers,
        lastPage: 1,
        firstPageUrl: "",
        path: "",
        total: customers.length,
        lastPageUrl: "",
        nextPageUrl: null,
        prevPageUrl: null,
        from: 1,
        links: [],
        to: customers.length,
        currentPage: 1,
      );

      return DataSuccess(customersModel);
    } catch (e) {
      debugPrint('خطا در دریافت داده‌ها از دیتابیس محلی: $e');
      return DataFailed('خطا در دریافت داده‌ها از دیتابیس محلی: $e');
    }
  }

  /// جستجوی مشتریان
  Stream<List<Customer>> searchCustomers(String query) {
    // چه در حالت آنلاین و چه آفلاین، ابتدا از دیتابیس محلی استفاده می‌کنیم
    return localDataSource.searchCustomers(query);
  }

  Future<void> syncPendingChanges() async {
    final pendingCustomers = await localDataSource.getPendingSyncCustomers();
    for (final customer in pendingCustomers) {
      try {
        // پیاده‌سازی ارسال تغییرات به سرور
        // ...

        // علامت‌گذاری به عنوان همگام‌سازی شده
        await localDataSource.markAsSynced(customer.id);
      } catch (e) {
        debugPrint('خطا در همگام‌سازی مشتری ${customer.id}: $e');
      }
    }
  }

  Future<DataState<CustomersModel>> serachCustomers(
    String? customerId,
    String? name,
    String? family,
    String? mobile,
  ) async {
    try {
      // بررسی دسترسی به اینترنت
      final bool isConnected = await networkInfo.isConnected;

      if (isConnected) {
        try {
          // حالت آنلاین: دریافت از سرور
          final Response response = await apiProvider.getCustomers(
            1, // همیشه صفحه اول را برای جستجو دریافت می‌کنیم
            customerId,
            name,
            family,
            mobile,
          );

          // بررسی وضعیت پاسخ سرور
          if (response.statusCode == 200) {
            // بررسی اینکه response.data null نباشد
            if (response.data == null) {
              debugPrint('پاسخ سرور خالی است');
              return _searchCustomersFromLocalDatabase(
                customerId,
                name,
                family,
                mobile,
              );
            }

            final CustomersModel model = CustomersModel.fromJson(response.data);

            // ذخیره نتایج جستجو در دیتابیس محلی
            if (model.data.isNotEmpty) {
              try {
                await localDataSource.saveCustomersFromServer(model.data);
              } catch (e) {
                debugPrint('خطا در ذخیره نتایج جستجو: $e');
              }
            }

            return DataSuccess(model);
          } else {
            return DataFailed(
              response.statusMessage?.toString() ?? 'خطای نامشخص',
            );
          }
        } catch (e) {
          debugPrint('خطا در جستجوی آنلاین مشتریان: $e');
          debugPrint('استفاده از دیتابیس محلی برای جستجوی مشتریان');
          // در صورت خطا در ارتباط با سرور، از دیتابیس محلی استفاده می‌کنیم
          return _searchCustomersFromLocalDatabase(
            customerId,
            name,
            family,
            mobile,
          );
        }
      } else {
        // حالت آفلاین: استفاده از دیتابیس محلی
        return _searchCustomersFromLocalDatabase(
          customerId,
          name,
          family,
          mobile,
        );
      }
    } catch (e) {
      debugPrint('خطا در جستجوی مشتریان: $e');
      return DataFailed(e.toString());
    }
  }

  // استخراج منطق جستجوی داده‌ها از دیتابیس محلی به یک متد جداگانه
  Future<DataState<CustomersModel>> _searchCustomersFromLocalDatabase(
    String? customerId,
    String? name,
    String? family,
    String? mobile,
  ) async {
    debugPrint('استفاده از دیتابیس محلی برای جستجوی مشتریان');

    try {
      // فیلتر کردن مشتریان بر اساس پارامترهای جستجو
      // از استریم برای دریافت داده‌ها استفاده می‌کنیم
      final customers = await localDataSource.searchCustomers(name ?? "").first;

      final customersModel = CustomersModel(
        perPage: customers.length,
        data: customers,
        lastPage: 1,
        firstPageUrl: "",
        path: "",
        total: customers.length,
        lastPageUrl: "",
        nextPageUrl: null,
        prevPageUrl: null,
        from: 1,
        links: [],
        to: customers.length,
        currentPage: 1,
      );

      return DataSuccess(customersModel);
    } catch (e) {
      debugPrint('خطا در جستجوی داده‌ها از دیتابیس محلی: $e');
      return DataFailed('خطا در جستجوی داده‌ها از دیتابیس محلی: $e');
    }
  }
}
