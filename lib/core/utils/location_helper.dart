import 'package:flutter/services.dart';

/// کلاس کمکی برای دریافت موقعیت مکانی
class LocationHelper {
  static const MethodChannel _channel = MethodChannel('location_channel');

  /// دریافت موقعیت مکانی با استفاده از MethodChannel (روش سریع برای اندروید)
  static Future<Map<String, dynamic>?>
  getCurrentPositionWithMethodChannel() async {
    try {
      // ابتدا سعی می‌کنیم از MethodChannel استفاده کنیم (سریع‌تر)
      final result = await _channel.invokeMethod('getCurrentLocation');

      if (result != null &&
          result['latitude'] != null &&
          result['longitude'] != null) {
        // تبدیل نوع داده‌ها به Map<String, dynamic>
        final Map<String, dynamic> locationData = {
          'latitude': (result['latitude'] as num).toDouble(),
          'longitude': (result['longitude'] as num).toDouble(),
          'accuracy':
              result['accuracy'] != null
                  ? (result['accuracy'] as num).toDouble()
                  : 0.0,
          'altitude':
              result['altitude'] != null
                  ? (result['altitude'] as num).toDouble()
                  : 0.0,
          'heading':
              result['heading'] != null
                  ? (result['heading'] as num).toDouble()
                  : 0.0,
          'speed':
              result['speed'] != null
                  ? (result['speed'] as num).toDouble()
                  : 0.0,
          'speedAccuracy':
              result['speedAccuracy'] != null
                  ? (result['speedAccuracy'] as num).toDouble()
                  : 0.0,
          'altitudeAccuracy':
              result['altitudeAccuracy'] != null
                  ? (result['altitudeAccuracy'] as num).toDouble()
                  : 0.0,
          'headingAccuracy':
              result['headingAccuracy'] != null
                  ? (result['headingAccuracy'] as num).toDouble()
                  : 0.0,
        };

        return locationData;
      }
    } catch (e) {}

    // اگر MethodChannel موفق نبود، null برمی‌گردانیم
    return null;
  }

  /// دریافت موقعیت مکانی با استراتژی هوشمند
  static Future<Map<String, dynamic>?> getCurrentPositionSmart() async {
    try {
      // فقط از MethodChannel استفاده می‌کنیم
      final methodChannelResult = await getCurrentPositionWithMethodChannel();
      if (methodChannelResult != null) {
        return methodChannelResult;
      }

      // اگر MethodChannel موفق نبود، null برمی‌گردانیم
      return null;
    } catch (e) {
      return null;
    }
  }
}
