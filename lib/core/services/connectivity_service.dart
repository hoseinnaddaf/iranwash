import 'dart:async';
import 'package:iranwash/core/utils/network_info.dart';
import 'package:iranwash/features/feature_request/presentaion/blocs/request/request_cubit.dart';
import 'package:iranwash/locator.dart';

/// کلاس سرویس همگام‌سازی که تغییرات اتصال را مدیریت می‌کند
class ConnectivityService {
  final NetworkInfo _networkInfo;
  late StreamSubscription _subscription;
  bool _wasConnected = false;

  ConnectivityService(this._networkInfo) {
    _init();
  }

  /// راه‌اندازی شنیدن تغییرات اتصال
  void _init() async {
    _wasConnected = await _networkInfo.isConnected;

    _subscription = _networkInfo.onConnectionChange.listen((isConnected) {
      if (isConnected && !_wasConnected) {
        // اتصال مجدد شناسایی شد، همگام‌سازی را شروع می‌کند
        print('اتصال اینترنت برقرار شد، شروع همگام‌سازی...');
        _syncData();
      }
      _wasConnected = isConnected;
    });
  }

  /// همگام‌سازی داده‌های آفلاین با سرور
  Future<void> _syncData() async {
    try {
      // همگام‌سازی درخواست‌ها
      final requestCubit = locator<RequestCubit>();
      await requestCubit.syncPendingChanges();

      // در آینده می‌توان سایر بخش‌ها را نیز همگام‌سازی کرد
      // مثال: await orderCubit.syncPendingChanges();

      print('همگام‌سازی با موفقیت انجام شد');
    } catch (e) {
      print('خطا در همگام‌سازی: $e');
    }
  }

  /// همگام‌سازی دستی داده‌ها (می‌تواند از طرف کاربر فراخوانی شود)
  Future<void> manualSync() async {
    return _syncData();
  }

  /// آزادسازی منابع
  void dispose() {
    _subscription.cancel();
  }
}
