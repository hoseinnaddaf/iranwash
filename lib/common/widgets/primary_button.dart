import 'package:flutter/material.dart';
import 'package:iranwash/config/app_colors.dart';


class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
      {super.key, required this.buttonText,
        required this.onPress}) ;

  final void Function()? onPress;
  final String buttonText;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
                onPressed: onPress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor ,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 3.0,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 24 , left: 24 ,  top: 14,  bottom: 14),
                  child: Text(buttonText  ,
                                style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize:16 ,color: AppColors.backgroundColor ,  fontWeight: FontWeight.w500 , letterSpacing: 0.06))
                ),
              ),
    );
    }
}