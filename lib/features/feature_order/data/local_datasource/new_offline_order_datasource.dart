import 'package:drift/drift.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/core/database/daos/offline_order_dao.dart';
import 'package:iranwash/core/database/daos/offline_order_service_dao.dart';
import 'package:iranwash/features/feature_order/data/model/order_request.dart';
import 'package:iranwash/features/feature_order/data/model/order_response.dart';
import 'package:iranwash/features/feature_order/data/model/service_model.dart';
import 'package:intl/intl.dart';

/// کلاس منبع داده برای کار با سفارشات آفلاین (سیستم جدید)
class NewOfflineOrderDataSource {
  final OfflineOrderDao _offlineOrderDao;
  final OfflineOrderServiceDao _offlineOrderServiceDao;

  NewOfflineOrderDataSource(AppDatabase db)
    : _offlineOrderDao = OfflineOrderDao(db),
      _offlineOrderServiceDao = OfflineOrderServiceDao(db);

  /// ثبت سفارش آفلاین جدید
  Future<int> saveOfflineOrder({
    required OrderRequest orderRequest,
    required String customerName,
    required String customerFamily,
    required String customerMobile,
    String? customerMobile2,
    required int? areaId,
    required String? areaName,
    required int shippingCost,
    required int discount,
    required List<Map<String, dynamic>> selectedServices,
  }) async {
    try {
      // Debug: بررسی مقدار requestId
      print('DEBUG: orderRequest.requestId = ${orderRequest.requestId}');
      print(
        'DEBUG: orderRequest.requestId is null: ${orderRequest.requestId == null}',
      );

      // ایجاد داده برای جدول سفارش آفلاین
      final orderCompanion = OfflineOrdersTableCompanion(
        customerName: Value(customerName),
        customerFamily: Value(customerFamily),
        customerMobile: Value(customerMobile),
        customerMobile2: Value(customerMobile2),
        address: Value(orderRequest.address ?? ''),
        areaId: Value(areaId ?? 0),
        areaName: Value(areaName),
        receiveDate: Value(orderRequest.getDate ?? ''),
        payStatus: Value(orderRequest.payStatus),
        latitude: Value(orderRequest.latitude),
        longitude: Value(orderRequest.longitude),
        shippingCost: Value(shippingCost),
        discount: Value(discount),
        requestId: Value(orderRequest.requestId),
        createdAt: Value(
          DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now()),
        ),
        isSynced: const Value(false),
      );

      // ثبت سفارش و دریافت شناسه
      final orderId = await _offlineOrderDao.insertOfflineOrder(orderCompanion);

      print('DEBUG: سفارش با شناسه $orderId ذخیره شد');

      // بررسی اینکه آیا requestId در دیتابیس ذخیره شده است
      final savedOrder = await _offlineOrderDao.getOfflineOrderById(orderId);
      print('DEBUG: requestId ذخیره شده در دیتابیس: ${savedOrder?.requestId}');

      // ثبت خدمات سفارش
      for (var service in selectedServices) {
        int? finalMeter;

        // اول بررسی کن که آیا مقدار meter از UI آمده
        if (service['meter'] != null) {
          finalMeter = service['meter'] as int;
        } else {
          // اگر نه، سعی کن از توضیحات استخراج کنی
          final description = service['description'] ?? '';
          if (description.isNotEmpty) {
            final meterMatch = RegExp(r'(\d+)\s*متر').firstMatch(description);
            if (meterMatch != null) {
              finalMeter = int.tryParse(meterMatch.group(1) ?? '');
            }
          }
        }

        final serviceCompanion = _offlineOrderServiceDao.createServiceCompanion(
          offlineOrderId: orderId,
          serviceId: service['id'],
          serviceName: service['title'],
          count: service['count'],
          price: service['price'],
          description: service['description'] ?? '',
          meter: finalMeter,
        );

        await _offlineOrderServiceDao.insertOfflineOrderService(
          serviceCompanion,
        );
      }

      return orderId;
    } catch (e) {
      rethrow;
    }
  }

  /// آپدیت کردن سفارش آفلاین با اطلاعات سرور بعد از همگام‌سازی موفق
  Future<bool> updateOrderWithServerResponse(
    int offlineOrderId,
    OrderResponse serverResponse,
  ) async {
    try {
      return await _offlineOrderDao.updateOrderWithServerResponse(
        offlineOrderId,
        serverResponse,
      );
    } catch (e) {
      return false;
    }
  }

  /// دریافت سفارش آفلاین با شناسه خاص
  Future<OfflineOrderInfo?> getOfflineOrderById(int id) async {
    try {
      final order = await _offlineOrderDao.getOfflineOrderById(id);
      if (order == null) return null;

      final services = await _offlineOrderServiceDao.getOfflineOrderServices(
        id,
      );
      final serviceItems =
          services
              .map(
                (service) => OfflineOrderServiceInfo(
                  id: service.id,
                  serviceId: service.serviceId,
                  serviceName: service.serviceName ?? 'نامشخص',
                  count: service.count,
                  price: service.price,
                  description: service.description ?? '',
                  meter: service.meter,
                ),
              )
              .toList();

      return OfflineOrderInfo(
        id: order.id,
        customerName: order.customerName,
        customerFamily: order.customerFamily,
        customerMobile: order.customerMobile,
        customerMobile2: order.customerMobile2,
        address: order.address,
        areaId: order.areaId,
        areaName: order.areaName ?? 'نامشخص',
        receiveDate: order.receiveDate,
        payStatus: order.payStatus,
        shippingCost: order.shippingCost,
        discount: order.discount,
        createdAt: order.createdAt,
        isSynced: order.isSynced,
        latitude: order.latitude,
        longitude: order.longitude,
        requestId: order.requestId,
        services: serviceItems,
        // فیلدهای جدید سرور
        serverOrderId: order.serverOrderId,
        totalPrice: order.totalPrice,
        payPrice: order.payPrice,
        transPrice: order.transPrice,
        serverStatus: order.serverStatus,
        serverStatusId: order.serverStatusId,
        syncedAt: order.syncedAt,
      );
    } catch (e) {
      return null;
    }
  }

  /// دریافت همه سفارشات آفلاین
  Future<List<OfflineOrderInfo>> getAllOfflineOrders() async {
    try {
      final orders = await _offlineOrderDao.getAllOfflineOrders();
      return await _mapOrdersWithServices(orders);
    } catch (e) {
      return [];
    }
  }

  /// دریافت سفارشات آفلاین همگام‌نشده
  Future<List<OfflineOrderInfo>> getUnsyncedOfflineOrders() async {
    try {
      final orders = await _offlineOrderDao.getUnsyncedOfflineOrders();
      return await _mapOrdersWithServices(orders);
    } catch (e) {
      return [];
    }
  }

  /// تبدیل داده‌های خام به مدل‌های اطلاعاتی
  Future<List<OfflineOrderInfo>> _mapOrdersWithServices(
    List<dynamic> orders,
  ) async {
    final result = <OfflineOrderInfo>[];

    for (var order in orders) {
      final services = await _offlineOrderServiceDao.getOfflineOrderServices(
        order.id,
      );

      final serviceItems =
          services
              .map(
                (service) => OfflineOrderServiceInfo(
                  id: service.id,
                  serviceId: service.serviceId,
                  serviceName: service.serviceName ?? 'نامشخص',
                  count: service.count,
                  price: service.price,
                  description: service.description ?? '',
                  meter: service.meter,
                ),
              )
              .toList();

      result.add(
        OfflineOrderInfo(
          id: order.id,
          customerName: order.customerName,
          customerFamily: order.customerFamily,
          customerMobile: order.customerMobile,
          customerMobile2: order.customerMobile2,
          address: order.address,
          areaId: order.areaId,
          areaName: order.areaName ?? 'نامشخص',
          receiveDate: order.receiveDate,
          payStatus: order.payStatus,
          shippingCost: order.shippingCost,
          discount: order.discount,
          createdAt: order.createdAt,
          isSynced: order.isSynced,
          latitude: order.latitude,
          longitude: order.longitude,
          requestId: order.requestId,
          services: serviceItems,
          // فیلدهای جدید سرور
          serverOrderId: order.serverOrderId,
          totalPrice: order.totalPrice,
          payPrice: order.payPrice,
          transPrice: order.transPrice,
          serverStatus: order.serverStatus,
          serverStatusId: order.serverStatusId,
          syncedAt: order.syncedAt,
        ),
      );
    }

    return result;
  }

  /// علامت‌گذاری سفارش به عنوان همگام‌شده با سرور
  Future<bool> markOrderAsSynced(int orderId) async {
    return await _offlineOrderDao.markOrderAsSynced(orderId);
  }

  /// حذف سفارش آفلاین
  Future<bool> deleteOfflineOrder(int orderId) async {
    try {
      // حذف خدمات سفارش
      await _offlineOrderServiceDao.deleteOfflineOrderServices(orderId);
      // حذف سفارش
      final deletedCount = await _offlineOrderDao.deleteOfflineOrder(orderId);
      return deletedCount > 0;
    } catch (e) {
      return false;
    }
  }
}

/// مدل اطلاعاتی سفارش آفلاین
class OfflineOrderInfo {
  final int id;
  final String customerName;
  final String customerFamily;
  final String customerMobile;
  final String? customerMobile2;
  final String address;
  final int areaId;
  final String areaName;
  final String receiveDate;
  final bool payStatus;
  final int shippingCost;
  final int discount;
  final String createdAt;
  final bool isSynced;
  final String? latitude;
  final String? longitude;
  final String? requestId;
  final List<OfflineOrderServiceInfo> services;

  // فیلدهای جدید برای اطلاعات سرور
  final int? serverOrderId;
  final int? totalPrice;
  final int? payPrice;
  final int? transPrice;
  final String? serverStatus;
  final int? serverStatusId;
  final String? syncedAt;

  OfflineOrderInfo({
    required this.id,
    required this.customerName,
    required this.customerFamily,
    required this.customerMobile,
    this.customerMobile2,
    required this.address,
    required this.areaId,
    required this.areaName,
    required this.receiveDate,
    required this.payStatus,
    required this.shippingCost,
    required this.discount,
    required this.createdAt,
    required this.isSynced,
    this.latitude,
    this.longitude,
    this.requestId,
    required this.services,
    // فیلدهای جدید سرور
    this.serverOrderId,
    this.totalPrice,
    this.payPrice,
    this.transPrice,
    this.serverStatus,
    this.serverStatusId,
    this.syncedAt,
  });

  /// محاسبه مجموع قیمت خدمات
  int get totalServicesPrice {
    int total = 0;
    for (var service in services) {
      if (service.meter != null && service.meter! > 0) {
        // برای سرویس‌های متردار: متر × قیمت × تعداد
        total += service.meter! * service.price * service.count;
      } else {
        // برای سرویس‌های عادی: قیمت × تعداد
        total += service.price * service.count;
      }
    }
    return total;
  }

  /// محاسبه قیمت نهایی (از سرور اگر موجود است، وگرنه محاسبه محلی)
  int get finalPrice {
    if (payPrice != null) {
      return payPrice!; // اگر از سرور دریافت شده باشد
    }
    return totalServicesPrice + shippingCost - discount; // محاسبه محلی
  }

  /// قیمت حمل و نقل نهایی (از سرور اگر موجود است، وگرنه محلی)
  int get finalTransPrice {
    return transPrice ?? shippingCost;
  }
}

/// مدل اطلاعاتی خدمت سفارش آفلاین
class OfflineOrderServiceInfo {
  final int id;
  final int serviceId;
  final String serviceName;
  final int count;
  final int price;
  final String description;
  final int? meter;

  OfflineOrderServiceInfo({
    required this.id,
    required this.serviceId,
    required this.serviceName,
    required this.count,
    required this.price,
    required this.description,
    this.meter,
  });
}
