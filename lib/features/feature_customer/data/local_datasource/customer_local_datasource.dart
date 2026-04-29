import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/daos/customer_dao.dart';
import 'package:iranwash/features/feature_customer/data/models/customers_model.dart';

/// کلاس منبع داده محلی برای دسترسی به داده‌های مشتریان در دیتابیس محلی
class CustomerLocalDataSource {
  final CustomerDao _customerDao;

  CustomerLocalDataSource(AppDatabase db) : _customerDao = CustomerDao(db);

  /// دریافت همه مشتریان به صورت استریم
  Stream<List<Customer>> watchAllCustomers() {
    debugPrint('درخواست دریافت همه مشتریان از دیتابیس محلی');
    return _customerDao.watchAllCustomers().map((customers) {
      debugPrint('تعداد مشتریان دریافت شده از DAO: ${customers.length}');
      return customers.map((customer) => _mapToCustomer(customer)).toList();
    });
  }

  /// جستجوی مشتریان
  Stream<List<Customer>> searchCustomers(String query) {
    return _customerDao
        .searchCustomers(query)
        .map(
          (customers) =>
              customers.map((customer) => _mapToCustomer(customer)).toList(),
        );
  }

  /// تبدیل داده جدول به مدل داده
  Customer _mapToCustomer(CustomersTableData customer) {
    return Customer(
      id: customer.id,
      name: customer.name,
      family: customer.family,
      fullName: customer.fullName ?? "",
      mobile: customer.mobile,
      mobile2: customer.mobile2,
      address: customer.address ?? "",
      area: Area(id: customer.areaId, name: customer.areaName ?? ""),
    );
  }

  /// ایجاد مدل مشتریان از لیست
  CustomersModel _createCustomersModel(List<Customer> customers) {
    return CustomersModel(
      currentPage: 1,
      data: customers,
      firstPageUrl: "",
      from: 1,
      lastPage: 1,
      lastPageUrl: "",
      links: [],
      nextPageUrl: null,
      path: "",
      perPage: customers.length,
      prevPageUrl: "",
      to: customers.length,
      total: customers.length,
    );
  }

  /// ذخیره مشتریان از سرور در دیتابیس محلی
  Future<void> saveCustomersFromServer(List<Customer> customers) async {
    try {
      // اگر لیست خالی باشد، عملیات را متوقف کن
      if (customers.isEmpty) {
        debugPrint('لیست مشتریان خالی است. عملیات ذخیره‌سازی انجام نمی‌شود.');
        return;
      }

      debugPrint('شروع ذخیره‌سازی ${customers.length} مشتری در دیتابیس محلی');

      final customerCompanions =
          customers
              .map(
                (customer) => CustomersTableCompanion(
                  id: Value(customer.id),
                  name: Value(customer.name),
                  family: Value(customer.family),
                  fullName: Value(customer.fullName),
                  mobile: Value(customer.mobile),
                  mobile2: Value(customer.mobile2),
                  address: Value(customer.address),
                  areaId: Value(customer.area.id),
                  areaName: Value(customer.area.name),
                  needsSync: const Value(false),
                  syncOperation: const Value('none'),
                  syncTimestamp: Value(DateTime.now().millisecondsSinceEpoch),
                ),
              )
              .toList();

      await _customerDao.saveCustomersFromServer(customerCompanions);

      // بررسی نتیجه ذخیره‌سازی
      final savedCustomers = await watchAllCustomers().first;
      debugPrint(
        'بعد از ذخیره‌سازی: ${savedCustomers.length} مشتری در دیتابیس محلی وجود دارد',
      );
    } catch (e, stackTrace) {
      debugPrint('خطا در ذخیره مشتریان: $e');
      debugPrint('جزئیات خطا: $stackTrace');
    }
  }

  /// افزودن مشتری جدید به دیتابیس محلی
  Future<int> addCustomer(Customer customer) async {
    try {
      return await _customerDao.insertCustomer(
        CustomersTableCompanion(
          id: Value(customer.id),
          name: Value(customer.name),
          family: Value(customer.family),
          fullName: Value(customer.fullName),
          mobile: Value(customer.mobile),
          mobile2: Value(customer.mobile2),
          address: Value(customer.address),
          areaId: Value(customer.area.id),
          areaName: Value(customer.area.name),
          needsSync: const Value(true),
          syncOperation: const Value('create'),
          syncTimestamp: Value(DateTime.now().millisecondsSinceEpoch),
        ),
      );
    } catch (e, stackTrace) {
      debugPrint('خطا در افزودن مشتری جدید: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      return -1;
    }
  }

  /// دریافت مشتریان نیازمند همگام‌سازی
  Future<List<Customer>> getPendingSyncCustomers() async {
    try {
      final pendingCustomers = await _customerDao.getPendingSyncCustomers();
      if (pendingCustomers.isEmpty) {
        return [];
      }
      return pendingCustomers
          .map((customer) => _mapToCustomer(customer))
          .toList();
    } catch (e, stackTrace) {
      debugPrint('خطا در دریافت مشتریان نیازمند همگام‌سازی: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      return [];
    }
  }

  /// علامت‌گذاری مشتری به عنوان همگام‌سازی شده
  Future<bool> markAsSynced(int id) async {
    try {
      return await _customerDao.markAsSynced(id);
    } catch (e) {
      debugPrint('خطا در علامت‌گذاری مشتری: $e');
      return false;
    }
  }
}
