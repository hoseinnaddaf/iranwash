import 'package:flutter/material.dart';
import 'package:iranwash/config/app_colors.dart';

class LocationPermissionDialog extends StatelessWidget {
  final Function() onPermissionGranted;

  const LocationPermissionDialog({Key? key, required this.onPermissionGranted})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          Icon(Icons.location_on, color: AppColors.primaryColor),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'دسترسی به موقعیت مکانی',
              style: TextStyle(
                fontFamily: 'iranYekan',
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      content: Text(
        'برای ثبت سفارش نیاز به دسترسی به موقعیت مکانی شما داریم. این اطلاعات برای ثبت دقیق آدرس در سفارش مورد استفاده قرار می‌گیرد.',
        textAlign: TextAlign.justify,
      ),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
          onPressed: () async {
            Navigator.of(context).pop();

            // درخواست دسترسی به موقعیت مکانی
            // از آنجایی که MethodChannel استفاده می‌کنیم، مجوزها را در native Android بررسی می‌کنیم
            // مستقیماً callback را فراخوانی می‌کنیم
            onPermissionGranted();
          },
          child: Text(
            'اعطای دسترسی',
            style: TextStyle(
              fontFamily: 'iranYekan',
              fontSize: 16,
              color: AppColors.white,
            ),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(
            'انصراف',
            style: TextStyle(fontFamily: 'iranYekan', fontSize: 15),
          ),
        ),
      ],
    );
  }

  // نمایش دیالوگ درخواست دسترسی
  static Future<void> show(
    BuildContext context, {
    required Function() onPermissionGranted,
  }) async {
    // از آنجایی که MethodChannel استفاده می‌کنیم، مجوزها را در native Android بررسی می‌کنیم
    // مستقیماً callback را فراخوانی می‌کنیم
    onPermissionGranted();
  }
}
