import 'package:drift/drift.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/daos/order_dao.dart';
import 'package:iranwash/features/feature_order/data/model/orders_model.dart';

/// کلاس منبع داده محلی برای سفارش‌ها
class OrderLocalDataSource {
  final OrderDao _orderDao;

  OrderLocalDataSource(AppDatabase db) : _orderDao = OrderDao(db);

  /// تبدیل OrdersModel از API به OrdersTableCompanion
  List<OrdersTableCompanion> _mapOrdersToDb(
    OrdersModel ordersModel,
    String source,
  ) {
    return ordersModel.data.map((order) {
      return OrdersTableCompanion(
        id: Value(order.id),
        customer: Value(order.customer),
        address: Value(order.address),
        getDate: Value(order.getDate),
        backDate: Value(order.backDate.isEmpty ? null : order.backDate),
        inDriver: Value(order.inDriver.isEmpty ? null : order.inDriver),
        outDriver: Value(order.outDriver),
        statusId: Value(order.status.id),
        statusName: Value(order.status.name),
        payStatus: Value(order.payStatus),
        areaId: Value(order.area.id),
        areaName: Value(order.area.name),
        source: Value(source),
      );
    }).toList();
  }

  /// تبدیل OrdersTableData به Datum مدل سفارش
  List<Datum> _mapOrdersFromDb(List<OrdersTableData> ordersData) {
    return ordersData.map((order) {
      return Datum(
        id: order.id,
        customer: order.customer,
        address: order.address,
        getDate: order.getDate,
        backDate: order.backDate ?? '',
        inDriver: order.inDriver ?? '',
        outDriver: order.outDriver,
        status: OrderStatus(id: order.statusId, name: order.statusName),
        payStatus: order.payStatus,
        area: Area(id: order.areaId ?? 0, name: order.areaName ?? ''),
      );
    }).toList();
  }

  /// ذخیره سفارش‌ها در دیتابیس محلی
  Future<void> saveOrders(OrdersModel ordersModel, String source) async {
    try {
      final orders = _mapOrdersToDb(ordersModel, source);
      await _orderDao.saveOrdersFromServer(orders);
    } catch (e) {
      rethrow;
    }
  }

  /// دریافت همه سفارش‌ها از دیتابیس محلی
  Stream<List<Datum>> getAllOrders() {
    return _orderDao.watchAllOrders().map(_mapOrdersFromDb);
  }

  /// دریافت سفارش‌های آماده تحویل
  Stream<List<Datum>> getReadyOrders() {
    return _orderDao.watchReadyOrders().map(_mapOrdersFromDb);
  }

  /// دریافت سفارش‌های فیلتر شده
  Stream<List<Datum>> getFilteredOrders({
    String? customerName,
    String? getDate,
    String? status,
  }) {
    final stream = _orderDao
        .watchFilteredOrders(
          customerName: customerName,
          getDate: getDate,
          status: status,
        )
        .map(_mapOrdersFromDb);

    return stream;
  }

  /// دریافت سفارش‌های فیلتر شده به صورت سنکرون برای استفاده در حالت آفلاین
  Future<List<Datum>> getFilteredOrdersSync({
    String? customerName,
    String? getDate,
    String? status,
    String? source,
  }) async {
    List<OrdersTableData> orders;

    if (source == 'ready') {
      // برای سفارشات آماده تحویل، فقط سفارشات با source=ready را می‌آوریم
      orders = await _orderDao.getFilteredOrders(
        customerName: customerName,
        getDate: getDate,
        source: 'ready',
      );
    } else if (source == 'new') {
      // برای سفارشات عادی، فقط سفارشات با source=new را می‌آوریم
      orders = await _orderDao.getFilteredOrders(
        customerName: customerName,
        getDate: getDate,
        source: 'new',
      );
    } else if (status == 'آماده تحویل') {
      // روش قدیمی - برای سازگاری با کد قبلی
      orders = await _orderDao.getReadyOrders();

      // اعمال فیلترهای اضافی
      if (customerName != null && customerName.isNotEmpty) {
        orders =
            orders.where((o) => o.customer.contains(customerName)).toList();
      }

      if (getDate != null && getDate.isNotEmpty) {
        orders = orders.where((o) => o.getDate == getDate).toList();
      }
    } else {
      // برای سایر موارد، از روش عادی استفاده می‌کنیم
      orders = await _orderDao.getFilteredOrders(
        customerName: customerName,
        getDate: getDate,
        status: status,
      );
    }

    final result = _mapOrdersFromDb(orders);

    return result;
  }

  /// ثبت یک سفارش جدید به صورت محلی
  Future<int> insertOrder(Datum order) async {
    try {
      final dbOrder = OrdersTableCompanion(
        customer: Value(order.customer),
        address: Value(order.address),
        getDate: Value(order.getDate),
        backDate: Value(order.backDate.isEmpty ? null : order.backDate),
        inDriver: Value(order.inDriver.isEmpty ? null : order.inDriver),
        outDriver: Value(order.outDriver),
        statusId: Value(order.status.id),
        statusName: Value(order.status.name),
        payStatus: Value(order.payStatus),
        areaId: Value(order.area.id),
        areaName: Value(order.area.name),
      );
      return await _orderDao.insertOrder(dbOrder);
    } catch (e) {
      rethrow;
    }
  }

  /// به‌روزرسانی یک سفارش موجود
  Future<bool> updateOrder(Datum order) async {
    try {
      final dbOrder = OrdersTableCompanion(
        id: Value(order.id),
        customer: Value(order.customer),
        address: Value(order.address),
        getDate: Value(order.getDate),
        backDate: Value(order.backDate.isEmpty ? null : order.backDate),
        inDriver: Value(order.inDriver.isEmpty ? null : order.inDriver),
        outDriver: Value(order.outDriver),
        statusId: Value(order.status.id),
        statusName: Value(order.status.name),
        payStatus: Value(order.payStatus),
        areaId: Value(order.area.id),
        areaName: Value(order.area.name),
      );
      return await _orderDao.updateOrder(dbOrder);
    } catch (e) {
      return false;
    }
  }

  /// حذف یک سفارش
  Future<int> deleteOrder(int id) async {
    try {
      return await _orderDao.deleteOrder(id);
    } catch (e) {
      return 0;
    }
  }

  /// دریافت سفارش‌های در انتظار همگام‌سازی
  Future<List<Datum>> getPendingSyncOrders() async {
    try {
      final orders = await _orderDao.getPendingSyncOrders();
      return _mapOrdersFromDb(orders);
    } catch (e) {
      return [];
    }
  }

  /// علامت‌گذاری سفارش به عنوان همگام‌سازی شده
  Future<bool> markAsSynced(int id) async {
    try {
      return await _orderDao.markAsSynced(id);
    } catch (e) {
      return false;
    }
  }

  /// دریافت سفارش‌ها با pagination (صفحه‌بندی)
  Future<List<Datum>> getOrdersWithPagination({
    int page = 1,
    int perPage = 20,
    String? customerName,
    String? getDate,
    String? status,
    String? source,
  }) async {
    try {
      final orders = await _orderDao.getOrdersWithPagination(
        page: page,
        perPage: perPage,
        customerName: customerName,
        getDate: getDate,
        status: status,
        source: source,
      );

      final result = _mapOrdersFromDb(orders);

      return result;
    } catch (e) {
      return [];
    }
  }

  /// دریافت تعداد کل سفارش‌ها برای محاسبه pagination
  Future<int> getOrdersCount({
    String? customerName,
    String? getDate,
    String? status,
    String? source,
  }) async {
    try {
      return await _orderDao.getOrdersCount(
        customerName: customerName,
        getDate: getDate,
        status: status,
        source: source,
      );
    } catch (e) {
      return 0;
    }
  }

  /// دریافت سفارش‌های آماده تحویل با pagination
  Future<List<Datum>> getReadyOrdersWithPagination({
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final orders = await _orderDao.getReadyOrdersWithPagination(
        page: page,
        perPage: perPage,
      );

      final result = _mapOrdersFromDb(orders);

      return result;
    } catch (e) {
      return [];
    }
  }

  /// دریافت تعداد کل سفارش‌های آماده تحویل
  Future<int> getReadyOrdersCount() async {
    try {
      return await _orderDao.getReadyOrdersCount();
    } catch (e) {
      return 0;
    }
  }
}
