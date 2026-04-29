import 'package:drift/drift.dart';

/// جدول ارتباطی بین سفارشات و خدمات
class OrderServicesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get orderId => integer()();
  IntColumn get serviceId => integer()();
  IntColumn get count => integer()();
  TextColumn get description => text().nullable()();
  TextColumn get serviceName => text().nullable()();
}
