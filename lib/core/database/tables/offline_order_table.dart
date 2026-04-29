import 'package:drift/drift.dart';

/// جدول سفارش‌های آفلاین در دیتابیس محلی
/// این جدول برای ذخیره سفارشات در حالت عدم اتصال به اینترنت طراحی شده است
class OfflineOrdersTable extends Table {
  @override
  String get tableName => 'offline_orders';

  // فیلدهای اصلی جدول
  IntColumn get id => integer().autoIncrement()();
  TextColumn get customerName => text()();
  TextColumn get customerFamily => text()();
  TextColumn get customerMobile => text()();
  TextColumn get customerMobile2 => text().nullable()();
  TextColumn get address => text()();
  IntColumn get areaId => integer()();
  TextColumn get areaName => text().nullable()();
  TextColumn get receiveDate => text()();
  BoolColumn get payStatus => boolean().withDefault(const Constant(false))();

  // فیلدهای موقعیت مکانی
  TextColumn get latitude => text().nullable()();
  TextColumn get longitude => text().nullable()();

  // فیلدهای اضافی
  IntColumn get shippingCost => integer().withDefault(const Constant(0))();
  IntColumn get discount => integer().withDefault(const Constant(0))();
  TextColumn get createdAt => text()(); // تاریخ و زمان ایجاد سفارش آفلاین

  // فیلد request_id برای ارتباط با درخواست اولیه
  TextColumn get requestId => text().nullable()();

  // فیلدهای جدید برای ذخیره اطلاعات سرور
  IntColumn get serverOrderId => integer().nullable()(); // شناسه سفارش در سرور
  IntColumn get totalPrice => integer().nullable()(); // قیمت کل از سرور
  IntColumn get payPrice => integer().nullable()(); // مبلغ قابل پرداخت از سرور
  IntColumn get transPrice => integer().nullable()(); // هزینه حمل و نقل از سرور
  TextColumn get serverStatus => text().nullable()(); // وضعیت سفارش از سرور
  IntColumn get serverStatusId =>
      integer().nullable()(); // شناسه وضعیت سفارش از سرور
  TextColumn get syncedAt => text().nullable()(); // زمان همگام‌سازی با سرور

  // وضعیت ارسال
  BoolColumn get isSynced =>
      boolean().withDefault(const Constant(false))(); // آیا به سرور ارسال شده؟
}
