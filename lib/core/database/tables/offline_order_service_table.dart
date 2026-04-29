import 'package:drift/drift.dart';

/// جدول خدمات سفارش‌های آفلاین در دیتابیس محلی
/// این جدول ارتباط بین سفارشات آفلاین و خدمات انتخاب شده را برقرار می‌کند
class OfflineOrderServicesTable extends Table {
  @override
  String get tableName => 'offline_order_services';

  // کلید اصلی خودکار
  IntColumn get id => integer().autoIncrement()();

  // شناسه سفارش آفلاین (کلید خارجی به جدول offline_orders)
  IntColumn get offlineOrderId => integer()();

  // اطلاعات خدمت
  IntColumn get serviceId => integer()(); // شناسه خدمت
  TextColumn get serviceName => text().nullable()(); // نام خدمت
  IntColumn get count => integer()(); // تعداد
  TextColumn get description => text().nullable()(); // توضیحات
  IntColumn get price =>
      integer().withDefault(const Constant(0))(); // قیمت واحد
  IntColumn get meter => integer().nullable()(); // متراژ خدمت

  // ایجاد شاخص برای جستجوی سریع بر اساس شناسه سفارش
  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (offline_order_id) REFERENCES offline_orders(id) ON DELETE CASCADE',
  ];
}
