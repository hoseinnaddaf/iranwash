import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import '../../config/app_colors.dart';

class CustomAppbar extends StatefulWidget implements PreferredSizeWidget {
  final String titile;
  final VoidCallback? onPressed;

  const CustomAppbar(this.titile, {super.key, this.onPressed});

  @override
  State<CustomAppbar> createState() => _CustomAppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(70);
}

class _CustomAppbarState extends State<CustomAppbar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.primaryColor,
      centerTitle: true,
      title: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 25),
          Stack(
            children: [
              InkWell(
                onTap: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    SystemNavigator.pop();
                  }
                },
                child: Container(
                  alignment: Alignment.centerLeft,
                  height: 70,
                  child: SvgPicture.asset(
                    "assets/images/icons/back_arrow.svg",
                    height: 24,
                    width: 24,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),

              Container(
                height: 70,

                alignment: Alignment.center,
                child: Text(
                  widget.titile,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontSize: 20,
                    color: AppColors.textTitle,
                    height: 25 / 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.38,
                  ),
                ),
              ),

              InkWell(
                onTap: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    SystemNavigator.pop();
                  }
                },
                child: Container(
                  alignment: Alignment.centerRight,
                  height: 70,
                  child: IconButton(
                    icon: Icon(Icons.filter_list, color: AppColors.textTitle),

                    onPressed: widget.onPressed,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      leading: null,
    );
  }
}
