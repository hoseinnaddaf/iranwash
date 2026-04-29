import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iranwash/core/utils/prefs_operator.dart';
import 'package:iranwash/features/feature_auth/presentaion/screens/signin_screen.dart';
import 'package:iranwash/features/feature_setting/presentation/print_home.dart';

import 'package:iranwash/locator.dart';

import '../../config/app_colors.dart';
import '../../features/feature_home/presentaion/widgets/drawer_button.dart';

class Homedrawer extends StatelessWidget {
  const Homedrawer({super.key});

  @override
  Widget build(BuildContext context) {
    PrefsOperator prefsOperator = locator();

    var width = MediaQuery.of(context).size.width;

    var username = prefsOperator.getUsername();

    return Drawer(
      width: 300,
      child: Container(
        color: AppColors.backgroundColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: width,
              height: 170,
              color: AppColors.primaryColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16, right: 16),
                      child: IconButton(
                        icon: Icon(
                          Icons.arrow_back,
                          size: 24,
                          color: AppColors.white,
                        ),

                        onPressed: () {
                          Navigator.of(context).pop(); //
                        },
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(width: 16),
                      Icon(Icons.person, size: 24, color: AppColors.white),
                      SizedBox(width: 8),
                      Text(
                        'کاربر: ${username}',
                        style: TextStyle(
                          fontFamily: 'iranYekan',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(width: 34),
                      SizedBox(width: 16),
                      Text(
                        'شماره تماس: ۰۹۱۲۳۴۵۶۷۸۹',
                        style: TextStyle(
                          fontFamily: 'iranYekan',
                          fontSize: 13,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  DrawerIconButton(
                    title: 'تنظیمات',
                    icon: Iconsax.danger5,
                    tap: () {},
                  ),

                  // Add printer settings button
                  DrawerIconButton(
                    title: 'تنظیمات پرینتر',
                    icon: Icons.print,
                    tap: () {
                      Navigator.pop(context); // Close drawer
                      Navigator.pushNamed(context, PrinterHomePage.routeName);
                    },
                  ),

                  // Add logout button
                  DrawerIconButton(
                    title: 'خروج از حساب کاربری',

                    icon: Iconsax.logout,
                    tap: () async {
                      // Show confirmation dialog before logout
                      showDialog(
                        context: context,
                        builder: (BuildContext dialogContext) {
                          return AlertDialog(
                            title:  Text('خروج از حساب کاربری',   style: TextStyle(
                              fontFamily: 'iranYekan',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                            ),),
                            content: const Text(
                              'آیا مطمئن هستید می‌خواهید از حساب کاربری خود خارج شوید؟',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(dialogContext); // Close dialog
                                },
                                child: const Text('انصراف' , style: TextStyle(fontSize: 14),),
                              ),
                              TextButton(
                                onPressed: () async {
                                  // Close dialog
                                  Navigator.pop(dialogContext);
                                  // Close drawer
                                  Navigator.pop(context);

                                  // Perform logout
                                  await prefsOperator.logout();

                                  // Navigate to login screen and clear back stack
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    SigninScreen.routeName,
                                    (route) =>
                                        false, // Remove all previous routes
                                  );
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.red,
                                ),
                                child: const Text('خروج', style: TextStyle(fontSize: 14)),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
