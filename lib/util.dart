

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> checkBluetoothPermissions(BuildContext context) async {
  // For Android 12+
  if (await Permission.bluetoothConnect.status.isDenied ||
      await Permission.bluetoothScan.status.isDenied) {

    Map<Permission, PermissionStatus> statuses = await [
      Permission.bluetoothConnect,
      Permission.bluetoothScan,
    ].request();

    if (statuses[Permission.bluetoothConnect] != PermissionStatus.granted ||
        statuses[Permission.bluetoothScan] != PermissionStatus.granted) {

      // Show dialog if permission is permanently denied
      if (await Permission.bluetoothConnect.isPermanentlyDenied ||
          await Permission.bluetoothScan.isPermanentlyDenied) {
        _showSettingsDialog(context);
        return false;
      }

      return false;
    }
  }

  return true;
}

void _showSettingsDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) => AlertDialog(
      title: Text('بلوتوث اجازه دسترسی ندارد'),
      content: Text('برای استفاده از پرینتر بلوتوث، لطفاً اجازه دسترسی را در تنظیمات فعال کنید.'),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('بعداً'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            openAppSettings();
          },
          child: Text('تنظیمات'),
        ),
      ],
    ),
  );
}