import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:io' show Platform;

import 'package:url_launcher/url_launcher.dart';

import '../../common/widgets/custom_error_alert_dialog.dart'; // for non-web platforms

class UtilFunctions {
  static Response getErrorResponse(error) {
    return Response(
      requestOptions: error.requestOptions,
      statusCode: 0,
      statusMessage: "No Internet Connection",
      data: {"message": "No Internet Connection"}, // Provide some default data
    );
  }

  static void backPage(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      SystemNavigator.pop();
    }
  }

  String getPlatformInfo() {
    String platform = "";

    if (kIsWeb) {
      // Use JavaScript to detect the platform
      platform = 'Flutter Web';
    } else {
      platform = 'Flutter ${Platform.operatingSystem}';
    }

    return platform;
  }

  getShopBannerImagePath(int categoryId) {
    String imagePath;
    switch (categoryId) {
      case 1:
        imagePath = 'assets/images/shopBanner/shishlik.jpg';
        break;
      case 2:
        imagePath = 'assets/images/shopBanner/brekfast.jpg';
        break;
      case 3:
        imagePath = 'assets/images/shopBanner/resPage.png';
        break;
      case 4:
        imagePath = 'assets/images/shopBanner/tabakhi.jpg';
        break;
      case 5:
        imagePath = 'assets/images/shopBanner/ketring.png';
        break;
      case 6:
        imagePath = 'assets/images/shopBanner/kabab.jpg';
        break;
      case 7:
        imagePath = 'assets/images/shopBanner/sandwich.jpg';
        break;
      case 9:
      case 10:
        imagePath = 'assets/images/shopBanner/supermarket.jpg';
        break;
      case 11:
        imagePath = 'assets/images/shopBanner/nan.jpg';
        break;
      case 15:
        imagePath = 'assets/images/shopBanner/mive.jpg';
        break;
      case 16:
        imagePath = 'assets/images/shopBanner/shirini.jpg';
        break;
      case 24:
        imagePath = 'assets/images/shopBanner/bastani.jpg';
        break;
      default:
        imagePath =
            'assets/images/shopBanner/resPage.png'; // Default image if category is not recognized
        break;
    }

    return imagePath;
  }

  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  void showCustomErrorAlertDialog(BuildContext context, List<String> errors) {
    showDialog(
      context: context,
      barrierDismissible: false, // User must tap button to close dialog
      builder: (BuildContext context) {
        return CustomErrorAlertDialog(
          title: 'خطا',
          messages: errors,
          primaryButtonText: 'تایید',
          onPrimaryPressed: () {
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  // تبدیل عدد به فرمت قیمت با جداکننده هزارگان (نقطه)
  static String formatPrice(int price) {
    final priceString = price.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < priceString.length; i++) {
      if ((priceString.length - i) % 3 == 0 && i > 0) {
        buffer.write('.');
      }
      buffer.write(priceString[i]);
    }

    return buffer.toString();
  }

  // تبدیل عدد به فرمت قیمت با جداکننده هزارگان (نقطه) - برای اعداد اعشاری
  static String formatPriceWithDecimal(double price) {
    final priceString = price.toStringAsFixed(0);
    final buffer = StringBuffer();

    for (int i = 0; i < priceString.length; i++) {
      if ((priceString.length - i) % 3 == 0 && i > 0) {
        buffer.write('.');
      }
      buffer.write(priceString[i]);
    }

    return buffer.toString();
  }
}
