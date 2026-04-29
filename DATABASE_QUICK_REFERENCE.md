# چک‌لیست سریع مایگریشن دیتابیس

## 🚀 دستورات ضروری

### تولید کدهای Drift
```bash
# تولید فایل‌های .g.dart
flutter packages pub run build_runner build

# پاک کردن و تولید مجدد
flutter packages pub run build_runner clean
flutter packages pub run build_runner build --delete-conflicting-outputs

# نظارت بر تغییرات
flutter packages pub run build_runner watch
```

### پاک کردن دیتابیس (محیط توسعه)
```dart
// در app_database.dart - تابع _openConnection()
if (file.existsSync()) {
  file.deleteSync();
}
```

## 📋 چک‌لیست اضافه کردن فیلد جدید

### ✅ مرحله ۱: ویرایش جدول
- [ ] فایل جدول را در `lib/core/database/tables/` ویرایش کنید
- [ ] فیلد جدید را با نوع مناسب تعریف کنید
- [ ] از `nullable()` برای فیلدهای اختیاری استفاده کنید
- [ ] مقدار پیش‌فرض مناسب تعریف کنید

### ✅ مرحله ۲: افزایش نسخه اسکیما
- [ ] در `app_database.dart` نسخه را افزایش دهید
- [ ] از شماره‌های متوالی استفاده کنید (12 → 13 → 14)

### ✅ مرحله ۳: تولید کدها
- [ ] `flutter packages pub run build_runner build --delete-conflicting-outputs`
- [ ] بررسی خطاهای احتمالی

### ✅ مرحله ۴: تست
- [ ] `flutter run`
- [ ] بررسی عملکرد برنامه
- [ ] تست عملیات CRUD

## 🔧 مثال عملی

### اضافه کردن فیلد `email` به `CustomersTable`

```dart
// 1. ویرایش جدول
class CustomersTable extends Table {
  // فیلدهای موجود...
  TextColumn get email => text().nullable()(); // فیلد جدید
}

// 2. افزایش نسخه
@override
int get schemaVersion => 13;

// 3. تولید کد
flutter packages pub run build_runner build --delete-conflicting-outputs
```

## ⚠️ مشکلات رایج و راه‌حل

| مشکل | راه‌حل |
|------|--------|
| Table already exists | پاک کردن دیتابیس و اجرای مجدد |
| Column not found | بررسی نام ستون و تولید مجدد کدها |
| Migration failed | افزایش نسخه اسکیما |
| Build runner error | پاک کردن و تولید مجدد |

## 📁 ساختار فایل‌ها

```
lib/core/database/
├── app_database.dart          # فایل اصلی دیتابیس
├── app_database.g.dart        # فایل تولید شده
├── tables/                    # تعریف جداول
│   ├── customer_table.dart
│   ├── order_table.dart
│   └── ...
└── daos/                      # Data Access Objects
    ├── customer_dao.dart
    ├── order_dao.dart
    └── ...
```

## 🎯 نکات کلیدی

1. **همیشه نسخه اسکیما را افزایش دهید**
2. **از `nullable()` برای فیلدهای جدید استفاده کنید**
3. **قبل از تغییرات، از دیتابیس پشتیبان تهیه کنید**
4. **تست کنید، تست کنید، تست کنید!**
5. **مستندات را به‌روزرسانی کنید**

## 📞 در صورت مشکل

1. لاگ‌های برنامه را بررسی کنید
2. فایل دیتابیس را پاک کنید
3. کدها را مجدداً تولید کنید
4. برنامه را مجدداً اجرا کنید

---

**یادآوری**: این چک‌لیست برای مراجعه سریع است. برای جزئیات کامل به `DATABASE_MIGRATION_GUIDE.md` مراجعه کنید. 