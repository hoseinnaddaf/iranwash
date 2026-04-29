

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../config/app_colors.dart';

class DrawerIconButton extends StatelessWidget {

  final String title ;
  final IconData icon  ;
  // final Function? tap ;
  final VoidCallback tap;

  const DrawerIconButton({super.key, required this.title , required this.icon  ,required this.tap });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: tap,
      child: Container(
        margin: const EdgeInsets.only(top: 16,bottom: 16),
        child: Container(
          child: Column(
              children:[
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [

                    Icon(
                      icon,
                      size: 24,
                      color: AppColors.textBody,
                    ), const SizedBox(
                      width: 8,
                    ),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize : 16 , color: AppColors.textBody , height: 22/16 , fontWeight: FontWeight.w400 , letterSpacing: -0.41),
                    ),


                  ],
                ),
              ]
          ),

        ),
      ),
    ) ;
  }
}
