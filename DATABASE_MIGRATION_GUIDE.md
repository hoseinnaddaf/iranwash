# راهنمای کامل مایگریشن دیتابیس آفلاین

## مقدمه
این راهنما مراحل کامل اضافه کردن متغیر جدید به جداول دیتابیس آفلاین در پروژه Flutter را توضیح می‌دهد. پروژه از کتابخانه **Drift** برای مدیریت دیتابیس SQLite استفاده می‌کند.

## ساختار فعلی دیتابیس
- **فایل اصلی**: `lib/core/database/app_database.dart`
- **جداول**: در پوشه `lib/core/database/tables/`
- **DAO ها**: در پوشه `lib/core/database/daos/`
- **نسخه فعلی اسکیما**: 12

## سناریو ۱: ساخت دیتابیس از ابتدا

### مراحل:

#### ۱. تعریف جدول جدید
در پوشه `lib/core/database/tables/` فایل جدید ایجاد کنید:

```dart
// example: lib/core/database/tables/new_table.dart
import 'package:drift/drift.dart';

class NewTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get createdAt => integer()();
}
```

#### ۲. ایجاد DAO برای جدول جدید
در پوشه `lib/core/database/daos/` فایل جدید ایجاد کنید:

```dart
// example: lib/core/database/daos/new_table_dao.dart
import 'package:drift/drift.dart';
import '../tables/new_table.dart';

part 'new_table_dao.g.dart';

@DriftAccessor(tables: [NewTable])
class NewTableDao extends DatabaseAccessor<AppDatabase> with _$NewTableDaoMixin {
  NewTableDao(AppDatabase db) : super(db);

  Future<List<NewTableData>> getAllItems() => select(newTable).get();
  
  Future<int> insertItem(NewTableCompanion item) => into(newTable).insert(item);
  
  Future<bool> updateItem(NewTableCompanion item) => 
      update(newTable).replace(item);
  
  Future<int> deleteItem(int id) => 
      (delete(newTable)..where((t) => t.id.equals(id))).go();
}
```

#### ۳. اضافه کردن جدول و DAO به دیتابیس اصلی
فایل `lib/core/database/app_database.dart` را ویرایش کنید:

```dart
// اضافه کردن import
import 'tables/new_table.dart';
import 'daos/new_table_dao.dart';

@DriftDatabase(
  tables: [
    // جداول موجود
    RequestsTable,
    OrdersTable,
    AreasTable,
    ServicesTable,
    OrderServicesTable,
    OfflineOrdersTable,
    OfflineOrderServicesTable,
    CustomersTable,
    // جدول جدید
    NewTable,
  ],
  daos: [
    // DAO های موجود
    OrderDao,
    AreaDao,
    ServiceDao,
    OrderServiceDao,
    OfflineOrderDao,
    OfflineOrderServiceDao,
    RequestDao,
    CustomerDao,
    // DAO جدید
    NewTableDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  // افزایش نسخه اسکیما
  @override
  int get schemaVersion => 13; // افزایش از 12 به 13
  
  // بقیه کد بدون تغییر
}
```

#### ۴. تولید کدهای مورد نیاز
در ترمینال دستورات زیر را اجرا کنید:

```bash
# پاک کردن فایل‌های تولید شده قبلی
flutter packages pub run build_runner clean

# تولید مجدد فایل‌های مورد نیاز
flutter packages pub run build_runner build --delete-conflicting-outputs
```

#### ۵. تست دیتابیس
برای اطمینان از عملکرد صحیح:

```bash
# اجرای تست‌ها
flutter test

# اجرای برنامه
flutter run
```

## سناریو ۲: آپدیت دیتابیس موجود

### مراحل:

#### ۱. اضافه کردن فیلد جدید به جدول موجود
فایل جدول مورد نظر را ویرایش کنید:

```dart
// example: اضافه کردن فیلد جدید به customer_table.dart
class CustomersTable extends Table {
  // فیلدهای موجود
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().nullable()();
  TextColumn get family => text().nullable()();
  TextColumn get fullName => text().nullable()();
  TextColumn get mobile => text()();
  TextColumn get mobile2 => text().nullable()();
  TextColumn get address => text().nullable()();
  IntColumn get areaId => integer()();
  TextColumn get areaName => text().nullable()();
  BoolColumn get needsSync => boolean().withDefault(const Constant(false))();
  TextColumn get syncOperation => text().withDefault(const Constant('none'))();
  IntColumn get syncTimestamp => integer().nullable()();
  
  // فیلد جدید
  TextColumn get email => text().nullable()(); // فیلد جدید
  IntColumn get customerType => integer().withDefault(const Constant(1))(); // فیلد جدید
}
```

#### ۲. افزایش نسخه اسکیما
در فایل `lib/core/database/app_database.dart`:

```dart
@override
int get schemaVersion => 13; // افزایش از 12 به 13
```

#### ۳. تنظیم مایگریشن (اختیاری)
اگر نیاز به مایگریشن پیچیده دارید، در `MigrationStrategy`:

```dart
@override
MigrationStrategy get migration {
  return MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 13) {
        // اضافه کردن ستون جدید به جدول موجود
        await m.addColumn(customersTable, customersTable.email);
        await m.addColumn(customersTable, customersTable.customerType);
      }
    },
  );
}
```

#### ۴. تولید کدهای جدید
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

## دستورات ضروری

### ۱. پاک کردن دیتابیس برای تست
برای پاک کردن کامل دیتابیس در محیط توسعه، در فایل `app_database.dart`:

```dart
// در تابع _openConnection()
if (file.existsSync()) {
  debugPrint('Deleting old database for clean start...');
  file.deleteSync();
  debugPrint('Old database deleted successfully');
}
```

### ۲. تولید فایل‌های مورد نیاز
```bash
# تولید فایل‌های .g.dart
flutter packages pub run build_runner build

# پاک کردن و تولید مجدد
flutter packages pub run build_runner clean
flutter packages pub run build_runner build --delete-conflicting-outputs

# نظارت بر تغییرات و تولید خودکار
flutter packages pub run build_runner watch
```

### ۳. بررسی ساختار دیتابیس
```bash
# اجرای برنامه و بررسی لاگ‌ها
flutter run

# بررسی فایل دیتابیس (در محیط توسعه)
# مسیر: /data/data/[package_name]/databases/iranwash.db
```

## نکات مهم

### ۱. مدیریت نسخه‌ها
- همیشه قبل از تغییرات، نسخه اسکیما را افزایش دهید
- از شماره‌های متوالی استفاده کنید (12, 13, 14, ...)
- تغییرات را در کامیت‌های جداگانه ثبت کنید

### ۲. سازگاری با داده‌های موجود
- برای فیلدهای جدید از `nullable()` استفاده کنید
- مقدار پیش‌فرض مناسب تعریف کنید
- در صورت نیاز به مایگریشن پیچیده، از `onUpgrade` استفاده کنید

### ۳. تست و اعتبارسنجی
- همیشه بعد از تغییرات، برنامه را تست کنید
- داده‌های موجود را بررسی کنید
- عملکرد آفلاین را تست کنید

### ۴. پشتیبان‌گیری
- قبل از تغییرات مهم، از دیتابیس پشتیبان تهیه کنید
- تغییرات را در محیط توسعه تست کنید
- مستندات تغییرات را نگهداری کنید

## مثال عملی: اضافه کردن فیلد `phone` به جدول `CustomersTable`

### مرحله ۱: ویرایش جدول
```dart
// lib/core/database/tables/customer_table.dart
class CustomersTable extends Table {
  // فیلدهای موجود...
  
  // فیلد جدید
  TextColumn get phone => text().nullable()();
}
```

### مرحله ۲: افزایش نسخه
```dart
// lib/core/database/app_database.dart
@override
int get schemaVersion => 13;
```

### مرحله ۳: تولید کد
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### مرحله ۴: تست
```bash
flutter run
```

## عیب‌یابی مشکلات رایج

### مشکل ۱: خطای "Table already exists"
**راه حل**: پاک کردن دیتابیس و اجرای مجدد

### مشکل ۲: خطای "Column not found"
**راه حل**: بررسی صحت نام ستون‌ها و تولید مجدد کدها

### مشکل ۳: خطای "Migration failed"
**راه حل**: بررسی منطق مایگریشن و افزایش نسخه اسکیما

### مشکل ۴: عدم همگام‌سازی با سرور
**راه حل**: بررسی فیلدهای `needsSync` و `syncOperation`

## منابع مفید
- [مستندات Drift](https://drift.simonbinder.eu/)
- [راهنمای مایگریشن](https://drift.simonbinder.eu/docs/advanced-features/migrations/)
- [مثال‌های عملی](https://github.com/simolus3/drift/tree/master/examples)

---

**نکته**: این راهنما بر اساس ساختار فعلی پروژه شما تهیه شده است. در صورت تغییرات در ساختار پروژه، این راهنما را به‌روزرسانی کنید. 