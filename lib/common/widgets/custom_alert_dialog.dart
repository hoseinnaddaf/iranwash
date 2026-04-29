
import 'package:flutter/material.dart';

// Custom Alert Dialog with more features
class CustomAlertDialog extends StatelessWidget {
  final String title;
  final String message;
  final String primaryButtonText;
  final bool hasSecondaryButton ;
  final String secondaryButtonText;
  final VoidCallback? onPrimaryPressed;
  final VoidCallback? onSecondaryPressed;

  const CustomAlertDialog({
    super.key,
    required this.title,
    required this.message,
    this.primaryButtonText = 'OK',
    this.hasSecondaryButton = false,
    this.secondaryButtonText = 'Cancel',
    this.onPrimaryPressed,
    this.onSecondaryPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Text(
        message,
        style: const TextStyle(fontSize: 16),
      ),
      actions: <Widget>[
        (hasSecondaryButton) ? TextButton(
          onPressed: onSecondaryPressed ?? () => Navigator.of(context).pop(),
          child: Text(
            secondaryButtonText,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 16,
            ),
          ),
        ):SizedBox() ,
        TextButton(
          onPressed: onPrimaryPressed ?? () => Navigator.of(context).pop(),
          child: Text(
            primaryButtonText,
            style: const TextStyle(
              color: Colors.blue,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
