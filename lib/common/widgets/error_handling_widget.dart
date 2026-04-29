import 'package:flutter/material.dart';

import '../../../../config/app_colors.dart';
import 'custom_button.dart';


class ErrorHandlingWidget extends StatelessWidget {

  final void Function()? onPress;

  const ErrorHandlingWidget({super.key , required this.onPress});

  @override
  Widget build(BuildContext context) {

    var width = MediaQuery.of(context).size.width ;


    return Scaffold(
      body: Container(
        width: width,
        color: AppColors.backgroundColor,
        child: Padding(
          padding: const EdgeInsets.only(right: 24 , left: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset("assets/images/server_error2.png" , width: 250 ,height: 250, fit: BoxFit.cover,)  ,
              const SizedBox(height: 25,) ,
              Text('Internal Server Error' ,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize : 25, color: AppColors.textTitle , height: 30/25 , fontWeight: FontWeight.w700 , letterSpacing: 0.38),
              ) ,
              const SizedBox(height: 20,) ,
              Text('Sorry about this! It looks like there was an unexpected issue on our end.\nPlease try your action again in a few moments.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize : 16, color: AppColors.textTitle , height: 20/16 , fontWeight: FontWeight.w500 , letterSpacing: 0.38),
              ) ,



              const SizedBox(height: 35,) ,
              SizedBox(
                width: width,
                height: 48,
                child: CustomButton(buttonText: "Try again" ,buttonColor:AppColors.primaryColor ,
                  onPress:onPress ,radius:8 ,)
              )
            ],
          ),
        ),
      ),
    ) ;
  }
}
