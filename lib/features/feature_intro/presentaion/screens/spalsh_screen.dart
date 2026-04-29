
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/features/feature_auth/presentaion/screens/signin_screen.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';


import '../../../../config/app_colors.dart';
import '../../../../core/utils/prefs_operator.dart';
import '../../../../locator.dart';

import '../../../feature_home/presentaion/screens/home_screen.dart';
import '../blocs/splash_cubit/splash_cubit.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = "/splash" ;


  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {


  @override
  void initState() {
    super.initState() ;
    // goToHome();

    BlocProvider.of<SplashCubit>(context).checkConnectionEvent() ;

  }


  @override
  Widget build(BuildContext context) {

    var width = MediaQuery.of(context).size.width ;
    var height = MediaQuery.of(context).size.height ;


    return  SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset : false,
        body: Container(
          width: width,
          height: height,
          color: AppColors.backgroundColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      SizedBox(
                        width: 300,
                        height: 300,
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.fill,
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child:  Text("قالیشویی ایران " ,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 34, color: AppColors.primaryColor ,height: 41/34,  fontWeight: FontWeight.w700 , letterSpacing: 0.38)  ,  )
                            ) ,

                          ],
                        ),
                      ),

                    ],
                  )
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Center(
                      child: BlocConsumer<SplashCubit ,SplashState>(
                          builder: (context , state){

                            if(state.connectionStatus is ConnectionInitial || state.connectionStatus is ConnectionOn)
                            {
                              return Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: LoadingAnimationWidget.progressiveDots(
                                      color: AppColors.primaryColor,
                                      size: 50)
                              ) ;
                            }

                            if(state.connectionStatus is ConnectionOff)
                            {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                      color: AppColors.white,
                                      onPressed: (){
                                        BlocProvider.of<SplashCubit>(context).checkConnectionEvent() ;
                                      },
                                      icon: Icon(Icons.autorenew , color: AppColors.primaryColor,)) ,
                                  Text('مشکل در دسترسی به اینترنت ... ' ,
                                    style: Theme.of(context).textTheme.bodyMedium!.apply(color: AppColors.white) ,
                                  ) ,

                                ],
                              ) ;
                            }

                            return Container() ;

                          },
                          listener: (context ,state){
                            if(state.connectionStatus is ConnectionOn)
                            {
                              goToHome() ;
                            }
                          }
                      ),
                    ),
                    const SizedBox(height: 30,)
                  ],
                ),
              ),

            ],
          ),

        ),
      ),
    ) ;


  }

  Future<void> goToHome() async {

    PrefsOperator prefsOperator = locator() ;

    var shouldShowIntro = await prefsOperator.getIntroState() ;

    return Future.delayed(const Duration(seconds: 3) ,(){
      if(!prefsOperator.isLoggedin()) {
        if (shouldShowIntro) {
          Navigator.pushNamedAndRemoveUntil(context, SigninScreen.routeName,
              ModalRoute.withName("signin"));
        } else {
          Navigator.pushNamedAndRemoveUntil(context,  HomeScreen.routeName, ModalRoute.withName("home"));
        }
      }
      else {
        Navigator.pushNamedAndRemoveUntil(context,  HomeScreen.routeName, ModalRoute.withName("home"));
      }
    }) ;

  }

}
