import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';

import '../../config/app_colors.dart';

class CustomSignalAppbar extends StatefulWidget  implements PreferredSizeWidget{

   final String titile  ;

   const CustomSignalAppbar(this.titile, {super.key});

  @override
  State<CustomSignalAppbar> createState() => _CustomSignalAppbarState();

   @override
   Size get preferredSize => const Size.fromHeight(56.0);
}

class _CustomSignalAppbarState extends State<CustomSignalAppbar> {


  @override
  Widget build(BuildContext context) {
    return AppBar(

      backgroundColor: AppColors.white,
      title: Text(
        widget.titile,
        style: Theme.of(context)
            .textTheme
            .titleLarge
            ?.apply(color: AppColors.black),
      ),
      centerTitle: true,
      leading: IconButton(
        onPressed: () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          } else {
            SystemNavigator.pop();
          }
        },
        icon: Icon( Iconsax.arrow_left,
          size: 25,
          color: AppColors.black,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            // Add your onPressed action here
          },
          icon: Icon(
            Icons.share, // Use the desired icon here
            size: 25,
            color: AppColors.black,
          ),
        ),
      ],

    ) ;
  }
}
