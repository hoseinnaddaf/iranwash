import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/order_table.dart';

part 'order_dao.g.dart';

/// کلاس دسترسی به داده‌های سفارش‌ها
@DriftAccessor(tables: [OrdersTable])
class OrderDao extends DatabaseAccessor<AppDatabase> with _$OrderDaoMixin {
  /// سازنده کلاس
  OrderDao(AppDatabase db) : super(db);

  /// دریافت همه سفارش‌ها به صورت استریم
  Stream<List<OrdersTableData>> watchAllOrders() {
    return (select(ordersTable)..orderBy([
      (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
    ])).watch();
  }

  /// دریافت سفارش‌های آماده تحویل
  Stream<List<OrdersTableData>> watchReadyOrders() {
    // فهرستی از کلمات کلیدی مربوط به وضعیت آماده تحویل
    const List<String> readyStatusKeywords = [
      'آماده تحویل',
      'آماده',
      'آماده برای تحویل',
      'قابل تحویل',
      'ready to deliver',
      'ready for delivery',
      'ready',
    ];

    // بررسی می‌کنیم که statusName یکی از انواع وضعیت آماده تحویل باشد
    return (select(ordersTable)
          ..where((tbl) {
            Expression<bool> readyPredicate = const Constant(false);

            for (final keyword in readyStatusKeywords) {
              readyPredicate =
                  readyPredicate | tbl.statusName.like('%$keyword%');
            }

            return readyPredicate;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  /// دریافت سفارش‌های آماده تحویل (نسخه غیر استریم)
  Future<List<OrdersTableData>> getReadyOrders() {
    // فهرستی از کلمات کلیدی مربوط به وضعیت آماده تحویل
    const List<String> readyStatusKeywords = [
      'آماده تحویل',
      'آماده',
      'آماده برای تحویل',
      'قابل تحویل',
      'ready to deliver',
      'ready for delivery',
      'ready',
    ];

    // بررسی می‌کنیم که statusName یکی از انواع وضعیت آماده تحویل باشد
    return (select(ordersTable)
          ..where((tbl) {
            Expression<bool> readyPredicate = const Constant(false);

            for (final keyword in readyStatusKeywords) {
              readyPredicate =
                  readyPredicate | tbl.statusName.like('%$keyword%');
            }

            return readyPredicate;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
          ]))
        .get();
  }

  /// دریافت سفارش‌های فیلتر شده
  Stream<List<OrdersTableData>> watchFilteredOrders({
    String? customerName,
    String? getDate,
    String? status,
    String? source,
  }) {
    return (select(ordersTable)
          ..where((tbl) {
            Expression<bool> predicate = const Constant(true);

            if (customerName != null && customerName.isNotEmpty) {
              predicate = predicate & tbl.customer.contains(customerName);
            }

            if (getDate != null && getDate.isNotEmpty) {
              predicate = predicate & tbl.getDate.equals(getDate);
            }

            if (status != null && status.isNotEmpty) {
              // اگر وضعیت مورد نظر "آماده تحویل" است
              if (status == 'آماده تحویل') {
                const List<String> readyStatusKeywords = [
                  'آماده تحویل',
                  'آماده',
                  'آماده برای تحویل',
                  'قابل تحویل',
                  'ready to deliver',
                  'ready for delivery',
                  'ready',
                ];

                Expression<bool> readyPredicate = const Constant(false);
                for (final keyword in readyStatusKeywords) {
                  readyPredicate =
                      readyPredicate | tbl.statusName.like('%$keyword%');
                }

                predicate = predicate & readyPredicate;
              } else {
                predicate = predicate & tbl.statusName.equals(status);
              }
            }

            // فیلتر بر اساس منبع سفارش (عادی یا آماده)
            if (source != null && source.isNotEmpty) {
              predicate = predicate & tbl.source.equals(source);
            }

            return predicate;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  /// افزودن سفارش جدید
  Future<int> insertOrder(OrdersTableCompanion order) {
    return into(ordersTable).insert(
      order.copyWith(
        needsSync: Value(true),
        syncOperation: Value('create'),
        syncTimestamp: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  /// به‌روزرسانی سفارش موجود
  Future<bool> updateOrder(OrdersTableCompanion order) {
    return update(ordersTable).replace(
      order.copyWith(
        needsSync: Value(true),
        syncOperation: Value('update'),
        syncTimestamp: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  /// حذف سفارش
  Future<int> deleteOrder(int id) {
    return (delete(ordersTable)..where((t) => t.id.equals(id))).go();
  }

  /// ذخیره دسته‌ای سفارش‌ها از سرور (بدون نیاز به همگام‌سازی)
  Future<void> saveOrdersFromServer(List<OrdersTableCompanion> orders) async {
    await transaction(() async {
      if (orders.isEmpty) {
        print('لیست سفارشات خالی است');
        return;
      }

      print('شروع ذخیره ${orders.length} سفارش در دیتابیس محلی');

      // استفاده از batch operation برای بهبود عملکرد
      await batch((batch) {
        for (var order in orders) {
          batch.insert(
            ordersTable,
            order.copyWith(
              needsSync: const Value(false),
              syncOperation: const Value('none'),
            ),
            mode: InsertMode.insertOrReplace,
          );
        }
      });

      print('ذخیره ${orders.length} سفارش در دیتابیس محلی با موفقیت انجام شد');
    });
  }

  /// دریافت سفارش‌های نیازمند همگام‌سازی
  Future<List<OrdersTableData>> getPendingSyncOrders() async {
    return (select(ordersTable)
          ..where((t) => t.needsSync.equals(true))
          ..orderBy([(t) => OrderingTerm(expression: t.syncTimestamp)]))
        .get();
  }

  /// علامت‌گذاری سفارش به عنوان همگام‌سازی شده
  Future<bool> markAsSynced(int id) async {
    try {
      await (update(ordersTable)..where((t) => t.id.equals(id))).write(
        OrdersTableCompanion(
          needsSync: Value(false),
          syncOperation: Value('none'),
        ),
      );
      return true;
    } catch (e) {
      print('خطا در علامت‌گذاری سفارش: $e');
      return false;
    }
  }

  /// دریافت سفارش‌های فیلتر شده به صورت غیر استریم
  Future<List<OrdersTableData>> getFilteredOrders({
    String? customerName,
    String? getDate,
    String? status,
    String? source,
  }) {
    return (select(ordersTable)
          ..where((tbl) {
            Expression<bool> predicate = const Constant(true);

            if (customerName != null && customerName.isNotEmpty) {
              predicate = predicate & tbl.customer.contains(customerName);
            }

            if (getDate != null && getDate.isNotEmpty) {
              predicate = predicate & tbl.getDate.equals(getDate);
            }

            // پشتیبانی بهتر از فیلتر وضعیت
            if (status != null && status.isNotEmpty) {
              // اگر وضعیت مورد نظر "آماده تحویل" است
              if (status == 'آماده تحویل') {
                const List<String> readyStatusKeywords = [
                  'آماده تحویل',
                  'آماده',
                  'آماده برای تحویل',
                  'قابل تحویل',
                  'ready to deliver',
                  'ready for delivery',
                  'ready',
                ];

                Expression<bool> readyPredicate = const Constant(false);
                for (final keyword in readyStatusKeywords) {
                  readyPredicate =
                      readyPredicate | tbl.statusName.like('%$keyword%');
                }

                predicate = predicate & readyPredicate;
              } else {
                // برای سایر وضعیت‌ها، جستجوی دقیق انجام می‌دهیم
                predicate = predicate & tbl.statusName.equals(status);
              }
            }

            // فیلتر بر اساس منبع سفارش (عادی یا آماده)
            if (source != null && source.isNotEmpty) {
              predicate = predicate & tbl.source.equals(source);
            }

            return predicate;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
          ]))
        .get();
  }

  /// دریافت سفارش‌ها با pagination (صفحه‌بندی)
  Future<List<OrdersTableData>> getOrdersWithPagination({
    int page = 1,
    int perPage = 20,
    String? customerName,
    String? getDate,
    String? status,
    String? source,
  }) {
    final offset = (page - 1) * perPage;

    return (select(ordersTable)
          ..where((tbl) {
            Expression<bool> predicate = const Constant(true);

            if (customerName != null && customerName.isNotEmpty) {
              predicate = predicate & tbl.customer.contains(customerName);
            }

            if (getDate != null && getDate.isNotEmpty) {
              predicate = predicate & tbl.getDate.equals(getDate);
            }

            // پشتیبانی بهتر از فیلتر وضعیت
            if (status != null && status.isNotEmpty) {
              // اگر وضعیت مورد نظر "آماده تحویل" است
              if (status == 'آماده تحویل') {
                const List<String> readyStatusKeywords = [
                  'آماده تحویل',
                  'آماده',
                  'آماده برای تحویل',
                  'قابل تحویل',
                  'ready to deliver',
                  'ready for delivery',
                  'ready',
                ];

                Expression<bool> readyPredicate = const Constant(false);
                for (final keyword in readyStatusKeywords) {
                  readyPredicate =
                      readyPredicate | tbl.statusName.like('%$keyword%');
                }

                predicate = predicate & readyPredicate;
              } else {
                // برای سایر وضعیت‌ها، جستجوی دقیق انجام می‌دهیم
                predicate = predicate & tbl.statusName.equals(status);
              }
            }

            // فیلتر بر اساس منبع سفارش (عادی یا آماده)
            if (source != null && source.isNotEmpty) {
              predicate = predicate & tbl.source.equals(source);
            }

            return predicate;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
          ])
          ..limit(perPage, offset: offset))
        .get();
  }

  /// دریافت تعداد کل سفارش‌ها برای محاسبه pagination
  Future<int> getOrdersCount({
    String? customerName,
    String? getDate,
    String? status,
    String? source,
  }) {
    return (select(ordersTable)..where((tbl) {
      Expression<bool> predicate = const Constant(true);

      if (customerName != null && customerName.isNotEmpty) {
        predicate = predicate & tbl.customer.contains(customerName);
      }

      if (getDate != null && getDate.isNotEmpty) {
        predicate = predicate & tbl.getDate.equals(getDate);
      }

      // پشتیبانی بهتر از فیلتر وضعیت
      if (status != null && status.isNotEmpty) {
        // اگر وضعیت مورد نظر "آماده تحویل" است
        if (status == 'آماده تحویل') {
          const List<String> readyStatusKeywords = [
            'آماده تحویل',
            'آماده',
            'آماده برای تحویل',
            'قابل تحویل',
            'ready to deliver',
            'ready for delivery',
            'ready',
          ];

          Expression<bool> readyPredicate = const Constant(false);
          for (final keyword in readyStatusKeywords) {
            readyPredicate = readyPredicate | tbl.statusName.like('%$keyword%');
          }

          predicate = predicate & readyPredicate;
        } else {
          // برای سایر وضعیت‌ها، جستجوی دقیق انجام می‌دهیم
          predicate = predicate & tbl.statusName.equals(status);
        }
      }

      // فیلتر بر اساس منبع سفارش (عادی یا آماده)
      if (source != null && source.isNotEmpty) {
        predicate = predicate & tbl.source.equals(source);
      }

      return predicate;
    })).get().then((orders) => orders.length);
  }

  /// دریافت سفارش‌های آماده تحویل با pagination
  Future<List<OrdersTableData>> getReadyOrdersWithPagination({
    int page = 1,
    int perPage = 20,
  }) {
    final offset = (page - 1) * perPage;

    // فهرستی از کلمات کلیدی مربوط به وضعیت آماده تحویل
    const List<String> readyStatusKeywords = [
      'آماده تحویل',
      'آماده',
      'آماده برای تحویل',
      'قابل تحویل',
      'ready to deliver',
      'ready for delivery',
      'ready',
    ];

    // بررسی می‌کنیم که statusName یکی از انواع وضعیت آماده تحویل باشد
    return (select(ordersTable)
          ..where((tbl) {
            Expression<bool> readyPredicate = const Constant(false);

            for (final keyword in readyStatusKeywords) {
              readyPredicate =
                  readyPredicate | tbl.statusName.like('%$keyword%');
            }

            return readyPredicate;
          })
          ..orderBy([
            (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
          ])
          ..limit(perPage, offset: offset))
        .get();
  }

  /// دریافت تعداد کل سفارش‌های آماده تحویل
  Future<int> getReadyOrdersCount() {
    // فهرستی از کلمات کلیدی مربوط به وضعیت آماده تحویل
    const List<String> readyStatusKeywords = [
      'آماده تحویل',
      'آماده',
      'آماده برای تحویل',
      'قابل تحویل',
      'ready to deliver',
      'ready for delivery',
      'ready',
    ];

    // بررسی می‌کنیم که statusName یکی از انواع وضعیت آماده تحویل باشد
    return (select(ordersTable)..where((tbl) {
      Expression<bool> readyPredicate = const Constant(false);

      for (final keyword in readyStatusKeywords) {
        readyPredicate = readyPredicate | tbl.statusName.like('%$keyword%');
      }

      return readyPredicate;
    })).get().then((orders) => orders.length);
  }
}
