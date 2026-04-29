import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/request_table.dart';
import 'package:flutter/foundation.dart';

part 'request_dao.g.dart';

/// کلاس دسترسی به داده‌های درخواست‌ها
@DriftAccessor(tables: [RequestsTable])
class RequestDao extends DatabaseAccessor<AppDatabase> with _$RequestDaoMixin {
  /// سازنده کلاس
  RequestDao(AppDatabase db) : super(db);

  /// دریافت همه درخواست‌ها به صورت استریم
  Stream<List<RequestsTableData>> watchAllRequests() {
    return select(requestsTable).watch();
  }

  /// دریافت درخواست‌های فیلتر شده
  Stream<List<RequestsTableData>> watchFilteredRequests({
    String? customerName,
    String? getDate,
  }) {
    final query =
        select(requestsTable)
          ..where((tbl) {
            Expression<bool> predicate = const Constant<bool>(true);
            if (customerName != null && customerName.isNotEmpty) {
              predicate = tbl.customerName.contains(customerName);
            }
            if (getDate != null && getDate.isNotEmpty) {
              predicate = predicate & tbl.getDate.equals(getDate);
            }
            return predicate;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
          ]);
    return query.watch();
  }

  /// افزودن درخواست جدید
  Future<int> insertRequest(RequestsTableCompanion request) {
    try {
      return into(requestsTable).insert(request);
    } catch (e, stackTrace) {
      debugPrint('خطا در افزودن درخواست به دیتابیس: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      rethrow;
    }
  }

  /// به‌روزرسانی درخواست موجود
  Future<bool> updateRequest(RequestsTableCompanion request) {
    try {
      return update(requestsTable).replace(request);
    } catch (e, stackTrace) {
      debugPrint('خطا در به‌روزرسانی درخواست: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      rethrow;
    }
  }

  /// حذف درخواست
  Future<int> deleteRequest(int id) {
    try {
      return (delete(requestsTable)..where((t) => t.id.equals(id))).go();
    } catch (e, stackTrace) {
      debugPrint('خطا در حذف درخواست: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      rethrow;
    }
  }

  /// ذخیره دسته‌ای درخواست‌ها از سرور (بدون نیاز به همگام‌سازی)
  Future<void> saveRequestsFromServer(
    List<RequestsTableCompanion> requests,
  ) async {
    try {
      // اگر لیست خالی باشد، عملیات را متوقف کن
      if (requests.isEmpty) {
        debugPrint('لیست درخواست‌ها برای ذخیره در دیتابیس خالی است.');
        return;
      }

      await batch((batch) {
        // اضافه کردن درخواست‌های جدید
        for (var request in requests) {
          batch.insert(
            requestsTable,
            request,
            mode: InsertMode.insertOrReplace,
          );
        }
      });
    } catch (e, stackTrace) {
      debugPrint('خطا در ذخیره دسته‌ای درخواست‌ها: $e');
      debugPrint('جزئیات خطا: $stackTrace');
    }
  }

  /// دریافت درخواست‌های نیازمند همگام‌سازی
  Future<List<RequestsTableData>> getPendingSyncRequests() {
    try {
      return (select(requestsTable)
            ..where((t) => t.needsSync.equals(true))
            ..orderBy([(t) => OrderingTerm(expression: t.syncTimestamp)]))
          .get();
    } catch (e, stackTrace) {
      debugPrint('خطا در دریافت درخواست‌های نیازمند همگام‌سازی: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      rethrow;
    }
  }

  /// علامت‌گذاری درخواست به عنوان همگام‌سازی شده
  Future<bool> markAsSynced(int id) {
    try {
      return customUpdate(
        'UPDATE requests SET needs_sync = 0, sync_operation = \'none\' WHERE id = ?',
        variables: [Variable.withInt(id)],
        updates: {requestsTable},
      ).then((_) => true).catchError((error) {
        debugPrint('خطا در علامت‌گذاری درخواست: $error');
        return false;
      });
    } catch (e, stackTrace) {
      debugPrint('خطا در علامت‌گذاری درخواست: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      return Future.value(false);
    }
  }

  /// دریافت درخواست‌ها با pagination (صفحه‌بندی)
  Future<List<RequestsTableData>> getRequestsWithPagination({
    int page = 1,
    int perPage = 20,
    String? customerName,
    String? getDate,
  }) {
    final offset = (page - 1) * perPage;

    final query =
        select(requestsTable)
          ..where((tbl) {
            Expression<bool> predicate = const Constant<bool>(true);
            if (customerName != null && customerName.isNotEmpty) {
              predicate = tbl.customerName.contains(customerName);
            }
            if (getDate != null && getDate.isNotEmpty) {
              predicate = predicate & tbl.getDate.equals(getDate);
            }
            return predicate;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
          ])
          ..limit(perPage, offset: offset);

    return query.get();
  }

  /// دریافت تعداد کل درخواست‌ها برای محاسبه pagination
  Future<int> getRequestsCount({String? customerName, String? getDate}) {
    final query = select(requestsTable)..where((tbl) {
      Expression<bool> predicate = const Constant<bool>(true);
      if (customerName != null && customerName.isNotEmpty) {
        predicate = tbl.customerName.contains(customerName);
      }
      if (getDate != null && getDate.isNotEmpty) {
        predicate = predicate & tbl.getDate.equals(getDate);
      }
      return predicate;
    });

    return query.get().then((requests) => requests.length);
  }
}
