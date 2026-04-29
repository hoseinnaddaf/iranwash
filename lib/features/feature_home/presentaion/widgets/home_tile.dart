import 'package:flutter/material.dart';

class HomeTile extends StatelessWidget {
  final BuildContext context;
  final String title;
  final IconData icon;
  final Color color;
  final void Function()? onPress;
  final double? height;

  const HomeTile({
    super.key,
    required this.context,
    required this.title,
    required this.icon,
    required this.color,
    required this.onPress,
    this.height = 20, // Default height of 120
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Theme.of(context).cardColor,
      child: InkWell(
        onTap: onPress,
        child: SizedBox(
          height: height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 35, color: color),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'iranYekan',
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}