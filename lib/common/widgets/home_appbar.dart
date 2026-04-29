import 'package:flutter/material.dart';

import '../../config/app_colors.dart';

class HomeAppbar extends StatefulWidget  implements PreferredSizeWidget{

   final String titile  ;

   const HomeAppbar(this.titile, {super.key});

  @override
  State<HomeAppbar> createState() => _HomeAppbarState();

   @override
   Size get preferredSize => const Size.fromHeight(70);
}

class _HomeAppbarState extends State<HomeAppbar> {


  @override
  Widget build(BuildContext context) {
    return AppBar(

      backgroundColor: AppColors.primaryColor,
      centerTitle: true,
      title: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: 70,

            alignment: Alignment.center,
            child: Text(
              widget.titile,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize : 20, color: AppColors.textTitle , height: 25/20 , fontWeight: FontWeight.w700 , letterSpacing: 0.38),
            ),
          )
        ],
      ) ,

      leading: null


    ) ;
  }
}
