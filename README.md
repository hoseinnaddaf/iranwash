# ایران واش (Iran Wash)

<div dir="rtl">

## درباره پروژه
ایران واش یک اپلیکیشن موبایل مبتنی بر Flutter است که برای مدیریت سفارشات و درخواست‌های خدمات قالیشویی ایران طراحی شده است.
این برنامه به کاربران امکان ثبت، پیگیری و مدیریت سفارشات را در دو حالت آنلاین و آفلاین می‌دهد.

## ویژگی‌های اصلی

- **قابلیت کار آنلاین و آفلاین**: امکان ثبت سفارش حتی در نبود اتصال به اینترنت
- **مدیریت مشتریان**: امکان ثبت و نگهداری اطلاعات مشتریان
- **مدیریت منطقه‌ای**: تقسیم‌بندی سفارشات بر اساس مناطق جغرافیایی
- **صدور پیش‌فاکتور**: قابلیت صدور و پرینت پیش‌فاکتور برای مشتریان
- **موقعیت‌یابی**: استفاده از GPS برای ثبت موقعیت مکانی سفارشات
- **سینک‌سازی خودکار**: همگام‌سازی خودکار داده‌های آفلاین با سرور پس از اتصال به اینترنت
- **گزارش‌گیری**: امکان مشاهده گزارشات متنوع از وضعیت سفارشات

## معماری پروژه

این پروژه از معماری لایه‌ای (Clean Architecture) با الگوی BLoC برای مدیریت state استفاده می‌کند:

### لایه‌های اصلی

1. **لایه ارائه (Presentation)**: 
   - شامل صفحات، ویجت‌ها و BLoC‌ها برای مدیریت UI
   - استفاده از الگوی BLoC برای جداسازی منطق برنامه از UI

2. **لایه دامنه (Domain)**:
   - شامل Use Case‌ها و قراردادهای Repository
   - تعریف موجودیت‌های اصلی برنامه

3. **لایه داده (Data)**:
   - پیاده‌سازی Repository‌ها
   - منابع داده (Local و Remote)
   - مدل‌های داده

### الگوهای طراحی

- **Repository Pattern**: برای مدیریت منابع داده و ایجاد لایه انتزاعی برای دسترسی به داده
- **BLoC Pattern**: برای مدیریت وضعیت و جریان داده در برنامه
- **Dependency Injection**: استفاده از get_it برای تزریق وابستگی‌ها

## چالش‌ها و راه‌حل‌ها

### چالش ۱: مدیریت داده در حالت آفلاین
**راه‌حل**: پیاده‌سازی پایگاه داده محلی با استفاده از Drift (SQLite) و طراحی یک مکانیزم سینک‌سازی هوشمند که داده‌های آفلاین را پس از اتصال مجدد به اینترنت با سرور همگام می‌کند.

### چالش ۲: ساختار پیچیده درخواست‌ها
**راه‌حل**: طراحی مدل داده انعطاف‌پذیر برای مدیریت اطلاعات مشتری و منطقه که امکان تغییرات API را در نظر می‌گیرد. استفاده از Value Objects برای مدیریت بهتر داده‌ها و اعتبارسنجی.

### چالش ۳: مدیریت خطاها در API
**راه‌حل**: پیاده‌سازی سیستم مدیریت خطای جامع که خطاهای شبکه، خطاهای سرور و خطاهای اعتبارسنجی را پوشش می‌دهد و پیام‌های مناسب به کاربر نمایش می‌دهد.

### چالش ۴: مدیریت موقعیت مکانی
**راه‌حل**: استفاده از کتابخانه Geolocator برای دریافت و ذخیره موقعیت مکانی دقیق در زمان ثبت سفارش، حتی در حالت آفلاین.

### چالش ۵: صدور فاکتور
**راه‌حل**: طراحی سیستم پویای صدور پیش‌فاکتور که قابلیت شخصی‌سازی و پرینت را دارد و از داده‌های محلی یا API استفاده می‌کند.

## تکنولوژی‌های استفاده شده

- **Flutter**: فریم‌ورک اصلی توسعه اپلیکیشن
- **Dart**: زبان برنامه‌نویسی
- **Drift**: پایگاه داده محلی
- **Dio**: برای ارتباط با API
- **Flutter Bloc**: مدیریت state
- **Get_it**: تزریق وابستگی
- **Geolocator**: دریافت موقعیت مکانی
- **Persian DateTime Picker**: انتخاب تاریخ شمسی


</div>

---

<div dir="ltr">

# Iran Wash

## About the Project
Iran Wash is a Flutter-based mobile application designed for managing cleaning and carpet washing service orders and requests. The app enables users to create, track, and manage orders in both online and offline modes.

## Key Features

- **Online & Offline Functionality**: Order entry even without internet connection
- **Customer Management**: Recording and maintaining customer information
- **Area Management**: Organizing orders by geographical regions
- **Pre-invoice Generation**: Ability to generate and print pre-invoices for customers
- **Location Tracking**: Using GPS to record order locations
- **Automatic Synchronization**: Auto-sync of offline data with the server once internet connection is restored
- **Reporting**: Various reports on order status

## Project Architecture

This project implements Clean Architecture with the BLoC pattern for state management:

### Main Layers

1. **Presentation Layer**: 
   - Includes screens, widgets, and BLoCs for UI management
   - Utilizes the BLoC pattern to separate business logic from UI

2. **Domain Layer**:
   - Contains use cases and repository contracts
   - Defines core business entities

3. **Data Layer**:
   - Repository implementations
   - Data sources (Local and Remote)
   - Data models

### Design Patterns

- **Repository Pattern**: For data source management and abstraction
- **BLoC Pattern**: For state and data flow management
- **Dependency Injection**: Using get_it for injecting dependencies

## Challenges and Solutions

### Challenge 1: Offline Data Management
**Solution**: Implemented a local database using Drift (SQLite) and designed a smart synchronization mechanism that syncs offline data with the server after reconnection.

### Challenge 2: Complex Request Structure
**Solution**: Designed a flexible data model for customer and area information that accommodates API changes. Used Value Objects for better data management and validation.

### Challenge 3: API Error Handling
**Solution**: Implemented a comprehensive error handling system covering network errors, server errors, and validation errors with appropriate user messages.

### Challenge 4: Location Management
**Solution**: Utilized the Geolocator library to capture and store precise location data at order entry time, even in offline mode.

### Challenge 5: Invoice Generation
**Solution**: Designed a dynamic pre-invoice generation system with customization and printing capabilities, using either local data or API data.

## Technologies Used

- **Flutter**: Main app development framework
- **Dart**: Programming language
- **Drift**: Local database
- **Dio**: For API communication
- **Flutter Bloc**: State management
- **Get_it**: Dependency injection
- **Geolocator**: Location services
- **Persian DateTime Picker**: Persian calendar date selection

</div>
