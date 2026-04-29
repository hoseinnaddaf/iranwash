import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../config/app_colors.dart';
import '../blocs/bottom_nav_cubit/bottom_nav_cubit.dart';

// import '../../features/feature_auth/presentation/screens/mobile_signup_screen.dart';

class BottomNav extends StatefulWidget {
   PageController controller;

   BottomNav({super.key, required this.controller});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {


  late  BuildContext blocContext  ;

  @override
  void initState() {
    widget.controller.addListener(_listener);
    super.initState();
  }

  _listener() {

    double currentPage = widget.controller.page ?? 0;

    if( currentPage!= 0 ) {
      BlocProvider.of<BottomNavCubit>(blocContext).changeSelectedIndex(currentPage.toInt());
    }
  }



  @override
  Widget build(BuildContext context) {
    var primaryColor = Theme.of(context).primaryColor;
    TextTheme textTheme = Theme.of(context).textTheme;

    var height =  MediaQuery.of(context).size.height ;
    var width =  MediaQuery.of(context).size.width ;

    return Container(
      color: Colors.transparent,
      height: 70,
      width: width,
      child: Stack(
        children: [
          Container(
            height: 70,
            decoration:  BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20)),
              color: Colors.white ,
              boxShadow: [
                BoxShadow(
                  color: AppColors.gray200.withOpacity(0.4),
                  spreadRadius: 7,
                  blurRadius: 3,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],

            ),
          ),
          BlocBuilder<BottomNavCubit, int>(

            builder: (context, int state) {
              blocContext = context ;
              return  Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child:
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            state == 0 ?SvgPicture.asset(
                              "assets/images/icons/rectangle.svg" ,
                              height: 4,
                              width: 32,
                            ):const SizedBox(),
                            IconButton(
                                onPressed: () {
                                  /// change selected index
                                  BlocProvider.of<BottomNavCubit>(context).changeSelectedIndex(0);
                                  widget.controller.animateToPage(0, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                                },
                                icon:SvgPicture.asset(
                                  state == 0 ? "assets/images/icons/home_bold.svg" : "assets/images/icons/home_linear.svg",
                                  height: 30,
                                  width: 30,
                                )

                            ),
                            Text(
                              state == 0 ?  'Home' : '',
                              style: Theme.of(context).textTheme.titleSmall!.copyWith(color: AppColors.textColor ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            state == 1 ?SvgPicture.asset(
                              "assets/images/icons/rectangle.svg" ,
                              height: 4,
                              width: 32,
                            ):const SizedBox(),
                            IconButton(
                                onPressed: () async {
                                  BlocProvider.of<BottomNavCubit>(context).changeSelectedIndex(2);
                                  widget.controller.animateToPage(2, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                                },
                                icon: SvgPicture.asset(
                                  state == 1 ? "assets/images/icons/profile_bold.svg" : "assets/images/icons/profile_linear.svg",
                                  height: 30,
                                  width: 30,
                                )
                            ),
                            Text(
                              state == 1 ?'Profile' : '',
                              style: Theme.of(context).textTheme.titleSmall!.copyWith(color: AppColors.textColor ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                ],
              );
            },
          ),


        ],
      ),
    );
  }

  Future<bool> getDataFromPrefs() async {
    // Obtain shared preferences.
    final prefs = await SharedPreferences.getInstance();
    final bool loggedIn = prefs.getBool('user_loggedIn') ?? false;

    return loggedIn;
  }
}
