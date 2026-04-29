import 'package:iranwash/core/database/daos/request_dao.dart';
import 'package:iranwash/core/database/app_database.dart';
import 'package:iranwash/features/feature_request/data/models/requests_model.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

/// کلاس منبع داده محلی برای دسترسی به داده‌های درخواست‌ها در دیتابیس محلی
class RequestLocalDataSource {
  final RequestDao _requestDao;

  RequestLocalDataSource(this._requestDao);

  /// دریافت همه درخواست‌ها به صورت استریم
  Stream<List<Datum>> watchAllRequests() {
    return _requestDao.watchAllRequests().map(
      (requests) =>
          requests.map((request) => _mapToRequestDatum(request)).toList(),
    );
  }

  /// دریافت درخواست‌های فیلتر شده
  Stream<List<Datum>> watchFilteredRequests({
    String? customerName,
    String? getDate,
  }) {
    return _requestDao
        .watchFilteredRequests(customerName: customerName, getDate: getDate)
        .map(
          (requests) =>
              requests.map((request) => _mapToRequestDatum(request)).toList(),
        );
  }

  /// تبدیل داده جدول به مدل داده
  Datum _mapToRequestDatum(RequestsTableData request) {
    return Datum(
      id: request.id,
      customer: Customer(
        id: request.customerId,
        name: request.customerName,
        family: request.customerFamily,
      ),
      area: Area(id: request.areaId, name: request.areaName),
      address: request.address,
      mobile: request.mobile,
      createdAt: DateTime.now().toString(),
      title: "درخواست شماره ${request.id}",
      getDate: request.getDate,
      getAmPm: "صبح",
      creator: "کاربر محلی",
      status: request.status,
    );
  }

  /// ذخیره درخواست‌ها از سرور در دیتابیس محلی
  Future<void> saveRequestsFromServer(List<Datum> requests) async {
    try {
      // اگر لیست خالی باشد، عملیات را متوقف کن
      if (requests.isEmpty) {
        debugPrint(
          'لیست درخواست‌ها خالی است. عملیات ذخیره‌سازی انجام نمی‌شود.',
        );
        return;
      }

      final requestCompanions =
          requests
              .map(
                (request) => RequestsTableCompanion(
                  id: Value(request.id),
                  customerId: Value(request.customer.id),
                  customerName: Value(request.customer.name),
                  customerFamily: Value(request.customer.family),
                  areaId: Value(request.area.id),
                  areaName: Value(request.area.name),
                  address: Value(request.address),
                  mobile: Value(request.mobile ?? ''),
                  mobile2: const Value(null),
                  getDate: Value(request.getDate),
                  status: Value(request.status),
                  backDate: const Value(null),
                  description: const Value(null),
                  needsSync: const Value(false),
                  syncOperation: const Value('none'),
                  syncTimestamp: Value(DateTime.now().millisecondsSinceEpoch),
                ),
              )
              .toList();

      await _requestDao.saveRequestsFromServer(requestCompanions);
    } catch (e, stackTrace) {
      debugPrint('خطا در ذخیره درخواست‌ها: $e');
      debugPrint('جزئیات خطا: $stackTrace');
    }
  }

  /// افزودن درخواست جدید به دیتابیس محلی
  Future<int> addRequest(Datum request) async {
    try {
      return await _requestDao.insertRequest(
        RequestsTableCompanion(
          id: Value(request.id),
          customerId: Value(request.customer.id),
          customerName: Value(request.customer.name),
          customerFamily: Value(request.customer.family),
          areaId: Value(request.area.id),
          areaName: Value(request.area.name),
          address: Value(request.address),
          mobile: Value(request.mobile ?? ''),
          mobile2: const Value(null),
          getDate: Value(request.getDate),
          backDate: const Value(null),
          description: const Value(null),
          status: Value(request.status),
          needsSync: const Value(true),
          syncOperation: const Value('create'),
          syncTimestamp: Value(DateTime.now().millisecondsSinceEpoch),
        ),
      );
    } catch (e, stackTrace) {
      debugPrint('خطا در افزودن درخواست جدید: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      return -1;
    }
  }

  /// دریافت درخواست‌های نیازمند همگام‌سازی
  Future<List<Datum>> getPendingSyncRequests() async {
    try {
      final pendingRequests = await _requestDao.getPendingSyncRequests();
      if (pendingRequests.isEmpty) {
        return [];
      }
      return pendingRequests
          .map((request) => _mapToRequestDatum(request))
          .toList();
    } catch (e, stackTrace) {
      debugPrint('خطا در دریافت درخواست‌های نیازمند همگام‌سازی: $e');
      debugPrint('جزئیات خطا: $stackTrace');
      return [];
    }
  }

  /// علامت‌گذاری درخواست به عنوان همگام‌سازی شده
  Future<bool> markAsSynced(int id) async {
    try {
      return await _requestDao.markAsSynced(id);
    } catch (e) {
      debugPrint('خطا در علامت‌گذاری درخواست: $e');
      return false;
    }
  }
}
