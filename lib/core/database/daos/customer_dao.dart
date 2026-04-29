import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/customer_table.dart';
import 'package:flutter/foundation.dart';

part 'customer_dao.g.dart';

/// کلاس دسترسی به داده‌های مشتریان
@DriftAccessor(tables: [CustomersTable])
class CustomerDao extends DatabaseAccessor<AppDatabase>
    with _$CustomerDaoMixin {
  /// سازنده کلاس
  CustomerDao(AppDatabase db) : super(db);

  /// دریافت همه مشتریان به صورت استریم
  Stream<List<CustomersTableData>> watchAllCustomers() {
    return select(customersTable).watch();
  }

  /// دریافت مشتریان فیلتر شده
  Stream<List<CustomersTableData>> watchFilteredCustomers({
    String? name,
    String? family,
    String? mobile,
  }) {
    return (select(customersTable)..where((tbl) {
      Expression<bool> predicate = const Constant<bool>(true);

      if (name != null && name.isNotEmpty) {
        predicate = tbl.name.contains(name) | tbl.fullName.contains(name);
      }

      if (family != null && family.isNotEmpty) {
        predicate = predicate & tbl.family.contains(family);
      }

      if (mobile != null && mobile.isNotEmpty) {
        predicate = predicate & tbl.mobile.contains(mobile);
      }

      return predicate;
    })).watch();
  }

  /// جستجوی مشتریان با نام یا موبایل
  Stream<List<CustomersTableData>> searchCustomers(String query) {
    return (select(customersTable)..where((tbl) {
      Expression<bool> predicate = const Constant<bool>(true);

      if (query.isNotEmpty) {
        predicate =
            tbl.name.contains(query) |
            tbl.fullName.contains(query) |
            tbl.family.contains(query) |
            tbl.mobile.contains(query);
      }

      return predicate;
    })).watch();
  }

  /// افزودن مشتری جدید
  Future<int> insertCustomer(CustomersTableCompanion customer) {
    try {
      return into(customersTable).insert(customer);
    } catch (e, stackTrace) {
      debugPrint('خطا در افزودن مشتری به دیتابیس: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      rethrow;
    }
  }

  /// ذخیره دسته‌ای مشتریان از سرور (بدون نیاز به همگام‌سازی)
  Future<void> saveCustomersFromServer(
    List<CustomersTableCompanion> customers,
  ) async {
    try {
      // اگر لیست خالی باشد، عملیات را متوقف کن
      if (customers.isEmpty) {
        debugPrint('لیست مشتریان برای ذخیره در دیتابیس خالی است.');
        return;
      }

      debugPrint('شروع ذخیره ${customers.length} مشتری در دیتابیس محلی');

      // ابتدا محتوای فعلی جدول را بررسی کنیم
      final currentCustomers = await select(customersTable).get();
      debugPrint('تعداد مشتریان قبل از ذخیره‌سازی: ${currentCustomers.length}');

      await batch((batch) {
        // حذف مشتریان قبلی که نیاز به همگام‌سازی ندارند
        // batch.deleteWhere(customersTable, (row) => row.needsSync.equals(false));

        // اضافه کردن مشتریان جدید
        for (var customer in customers) {
          batch.insert(
            customersTable,
            customer,
            mode: InsertMode.insertOrReplace,
          );
        }
      });

      // بررسی نتیجه بعد از ذخیره‌سازی
      final newCustomers = await select(customersTable).get();
      debugPrint('تعداد مشتریان بعد از ذخیره‌سازی: ${newCustomers.length}');

      if (newCustomers.isNotEmpty) {
        debugPrint(
          'نمونه اولین مشتری ذخیره شده: ID=${newCustomers.first.id}, نام=${newCustomers.first.fullName ?? "نامشخص"}',
        );
      }

      debugPrint(
        '${customers.length} مشتری با موفقیت در دیتابیس محلی ذخیره شدند.',
      );
    } catch (e, stackTrace) {
      debugPrint('خطا در ذخیره دسته‌ای مشتریان: $e');
      debugPrint('جزئیات خطا: $stackTrace');
    }
  }

  /// دریافت مشتریان نیازمند همگام‌سازی
  Future<List<CustomersTableData>> getPendingSyncCustomers() {
    try {
      return (select(customersTable)
            ..where((t) => t.needsSync.equals(true))
            ..orderBy([(t) => OrderingTerm(expression: t.syncTimestamp)]))
          .get();
    } catch (e, stackTrace) {
      debugPrint('خطا در دریافت مشتریان نیازمند همگام‌سازی: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      rethrow;
    }
  }

  /// علامت‌گذاری مشتری به عنوان همگام‌سازی شده
  Future<bool> markAsSynced(int id) {
    try {
      return customUpdate(
        'UPDATE customers SET needs_sync = 0, sync_operation = \'none\' WHERE id = ?',
        variables: [Variable.withInt(id)],
        updates: {customersTable},
      ).then((_) => true).catchError((error) {
        debugPrint('خطا در علامت‌گذاری مشتری: $error');
        return false;
      });
    } catch (e, stackTrace) {
      debugPrint('خطا در علامت‌گذاری مشتری: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      return Future.value(false);
    }
  }
}
