
import 'package:flutter/material.dart';
import 'package:iranwash/common/widgets/initial_button.dart';
import 'package:iranwash/config/app_colors.dart';

// Custom Alert Dialog with more features
class CustomErrorAlertDialog extends StatefulWidget {
  final String title;
  final List<String>  messages;
  final String primaryButtonText;
  final bool hasSecondaryButton ;
  final String secondaryButtonText;
  final VoidCallback? onPrimaryPressed;
  final VoidCallback? onSecondaryPressed;

  const CustomErrorAlertDialog({
    super.key,
    required this.title,
    required this.messages,
    this.primaryButtonText = 'تایید',
    this.hasSecondaryButton = false,
    this.secondaryButtonText = 'انصراف',
    this.onPrimaryPressed,
    this.onSecondaryPressed,
  });

  @override
  State<CustomErrorAlertDialog> createState() => _CustomErrorAlertDialogState();
}

class _CustomErrorAlertDialogState extends State<CustomErrorAlertDialog> {

  final _scrollController = ScrollController();


  @override
  Widget build(BuildContext context) {

    var height =  MediaQuery.of(context).size.height ;
    var width =  MediaQuery.of(context).size.width ;



    return AlertDialog(

      backgroundColor: AppColors.backgroundBorder,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Row(
        children: [
          Icon(Icons.error ,
              color: AppColors.warningColor,
              size: 30,
          ) ,
          SizedBox(width: 8,),
          Text(
            widget.title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith( fontSize: 20 , color: AppColors.textPrimary , height: 24/20, fontWeight: FontWeight.w700, letterSpacing: 0.37 )  ,

          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(),
          SizedBox(height: 4,),

          Text(
            "لطفا موارد زیر را بررسی نمایید . ",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith( fontSize: 14 , color: AppColors.textPrimary , height: 18/14, fontWeight: FontWeight.w500, letterSpacing: -0.08 )  ,
          ),
          SizedBox(height: 8,) ,
          ...widget.messages
              .expand((item) => [
            Text(
              "- $item",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, color: AppColors.warningColor, height: 18 / 14, fontWeight: FontWeight.w400, letterSpacing: -0.08,),
            ),
            SizedBox(height: 4), // Add space after each Text widget
          ]),
          SizedBox( height: 8,) ,


        ],
      ),
      actions: <Widget>[
        (widget.hasSecondaryButton) ? TextButton(
          onPressed: widget.onSecondaryPressed ?? () => Navigator.of(context).pop(),
          child: Text(
            widget.secondaryButtonText,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 16,
            ),
          ),
        ):SizedBox() ,
        TextButton(
          onPressed: widget.onPrimaryPressed ?? () => Navigator.of(context).pop(),
          child: Text(
            widget.primaryButtonText,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16, color: AppColors.primaryColor, height: 18 / 14, fontWeight: FontWeight.w700, letterSpacing: -0.08,),
          ),
        ),
      ],
    );
  }
}
