import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class NexusAlertDialog extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final Color iconColor;
  final Color titleColor;
  final Color messageColor;
  final List<Widget>? actions;

  const NexusAlertDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actions,
    this.icon = Icons.check_circle_outline,
    this.iconColor = MyColors.myGreen,
    this.titleColor = MyColors.myGreen,
    this.messageColor = const Color.fromARGB(220, 92, 92, 100),
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      backgroundColor: Colors.white,
      title: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: iconColor),
          Text(
            title,
            style: TextStyle(
              fontSize: 24,
              color: titleColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      content: Text(
        message,
        style: TextStyle(color: messageColor),
        textAlign: TextAlign.center,
      ),
      actions: actions,
    );
  }
}
