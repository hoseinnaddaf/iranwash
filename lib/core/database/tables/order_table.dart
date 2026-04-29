import 'package:drift/drift.dart';

/// جدول سفارش‌ها در دیتابیس محلی
class OrdersTable extends Table {
  @override
  String get tableName => 'orders';

  // فیلدهای اصلی جدول
  IntColumn get id => integer().autoIncrement()();
  TextColumn get customer => text()();
  TextColumn get address => text()();
  TextColumn get getDate => text()();
  TextColumn get backDate => text().nullable()();
  TextColumn get inDriver => text().nullable()();
  TextColumn get outDriver => text().nullable()();
  IntColumn get statusId => integer()();
  TextColumn get statusName => text()();
  BoolColumn get payStatus => boolean().withDefault(const Constant(false))();

  // فیلدهای منطقه
  IntColumn get areaId => integer().nullable()();
  TextColumn get areaName => text().nullable()();

  // فیلد مشخص کننده منبع سفارش ('new' برای سفارشات عادی، 'ready' برای سفارشات آماده)
  TextColumn get source => text().withDefault(const Constant('new'))();

  // فیلدهای مورد نیاز برای قابلیت آفلاین
  BoolColumn get needsSync => boolean().withDefault(const Constant(false))();
  TextColumn get syncOperation =>
      text().withDefault(
        const Constant('none'),
      )(); // none, create, update, delete
  IntColumn get syncTimestamp =>
      integer().withDefault(Constant(0))(); // برای ترتیب‌بندی همگام‌سازی‌ها
}
