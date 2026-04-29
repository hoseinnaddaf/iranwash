import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iranwash/common/widgets/custom_error_alert_dialog.dart';
import 'package:iranwash/common/widgets/custom_text_form_field.dart';
import 'package:iranwash/common/widgets/initial_button.dart';
import 'package:iranwash/common/widgets/loading_button.dart';
import 'package:iranwash/features/feature_auth/data/models/login_error_model.dart';
import 'package:iranwash/features/feature_auth/data/models/login_response.dart';
import 'package:iranwash/features/feature_auth/presentaion/blocs/login/login_cubit.dart';
import 'package:iranwash/features/feature_home/presentaion/screens/home_screen.dart';

import '../../../../common/widgets/custom_alert_dialog.dart';
import '../../../../config/app_colors.dart';
import '../../../../core/utils/prefs_operator.dart';
import '../../../../core/utils/util_functions.dart';
import '../../../../locator.dart';
import '../../data/models/login_validation_model.dart';

class SigninScreen extends StatefulWidget {
  static const routeName = "/signin" ;

  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {

  PrefsOperator prefsOperator = locator() ;


  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();


  final _formKey = GlobalKey<FormState>();
  bool _isTextEmpty = false;

  bool _obscurePasswordText = true;



  @override
  Widget build(BuildContext context) {


    var height =  MediaQuery.of(context).size.height ;
    var width =  MediaQuery.of(context).size.width ;


    return  BlocProvider(

        create: (context)=>LoginCubit(locator()),
        child:  SafeArea(
          child: Scaffold(
            resizeToAvoidBottomInset : false,
            body: Container(
              width: width,
              height: height,
              color: AppColors.backgroundColor,
              child: Padding(
                padding: const EdgeInsets.only(right: 24 , left: 24 , bottom: 48) ,
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 150,) ,

                      Center(
                        child: SizedBox(
                          width: 300,
                          height: 100,
                          child: Image.asset(
                            'assets/images/banner.png',
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 44,
                      ),

                      Text(
                        'نام کاربری',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize : 14 , color: AppColors.subText, fontWeight: FontWeight.w500 )  ,

                      ),
                      SizedBox(height: 8,) ,

                      CustomTextFormField(
                        controller: usernameController,
                        hintText:'' ,
                        onChanged: (value) {
                          if (value.isEmpty) {
                            setState(() {
                              _isTextEmpty =false ;
                            });
                          }
                          else
                          {
                            setState(() {
                              _isTextEmpty =true ;
                            });
                          }


                        },
                        validator: (value) {

                          if (value == null || value.isEmpty) {
                            return 'نام کاربری نمی تواند خالی باشد';
                          }



                          return null;
                        },
                      ) ,

                      const SizedBox(
                        height: 24,
                      ),

                      Text(
                        'رمزعبور',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize : 14 , color: AppColors.subText , fontWeight: FontWeight.w500 )  ,

                      ),
                      SizedBox(height: 8,) ,



                      CustomTextFormField(
                        controller: passwordController,
                        obscureText: _obscurePasswordText,
                        hintText: "",

                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePasswordText ? Icons.visibility_off : Icons.visibility,
                            color: AppColors.textTitle,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePasswordText = !_obscurePasswordText;
                            });
                          },
                        ),

                        onChanged: (value) {
                          if (value.isEmpty) {
                            setState(() {
                              _isTextEmpty =false ;
                            });
                          }
                          else
                          {
                            setState(() {
                              _isTextEmpty =true ;
                            });
                          }

                        },
                        validator: (value) {

                          if (value == null || value.isEmpty || value.length < 8) {
                            return 'The password field must be at least 8 characters.';
                          }

                          return null;
                        },


                      ) ,

                      SizedBox(height: 44,) ,



                      BlocConsumer<LoginCubit , LoginState> (
                          listener:(context , state){
                            if(state.authDataStatus is LoginDataCompleted)
                            {
                              final LoginDataCompleted authDataCompleted = state.authDataStatus as LoginDataCompleted  ;



                                final LoginResponse response = authDataCompleted.response ;


                              prefsOperator.saveUserToken(response.token, response.user.name , response.user.family);
                              Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, ModalRoute.withName("home"));

                            }
                            else if(state.authDataStatus is LoginDataValidationError)
                            {
                              final LoginDataValidationError authDataValidationErrors = state.authDataStatus as LoginDataValidationError  ;


                              //todo

                              /*final LoginValidationModel validationErrors = authDataValidationErrors.errorMessages ;

                                      UtilFunctions().showCustomErrorAlertDialog(context, validationErrors.errors.getErrors());
*/
                            }
                            else if(state.authDataStatus is LoginDataError)
                            {
                              final LoginDataError authDataError = state.authDataStatus as LoginDataError  ;
                              final String error = authDataError.error ;

                              List<String> errors = [error];

                              UtilFunctions().showCustomErrorAlertDialog(context, errors);

                            }

                          },
                          builder: (context , state)
                          {


                            if(state.authDataStatus is LoginDataLoading)
                            {
                              return LoadingButton(width:  width ) ;
                            }
                            else {
                              return InitialButton(
                                  onPress: () {

                                    if (_formKey.currentState!.validate()) {
                                      FocusManager.instance.primaryFocus?.unfocus();
                                      BlocProvider.of<LoginCubit>(
                                          context).checkLogin(
                                          usernameController.text , passwordController.text);
                                    }
                                  },
                                  buttonText: "ورود",
                                  isButtonActive: _isTextEmpty,
                                  width: width) ;
                            }


                          }
                      ) ,





                    ],
                  ),
                ),
              ),
            ),
          ),
        )
    );
  }
}
