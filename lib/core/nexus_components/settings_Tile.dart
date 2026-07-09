import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/strings.dart';

class SettingsTile extends StatelessWidget {
  final String? icon;
  final Widget? widget;
  final String title;
  final String? extratitle;

  const SettingsTile({
    super.key,
    required this.title,
    this.icon,
    this.widget,
    this.extratitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [MyStrings().myBoxShadow()],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (icon != null)
                Row(
                  children: [
                    Image.asset(icon!, color: MyColors.myBlue),
                    SizedBox(width: 10),
                  ],
                ),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: MyColors.myBlue,
                ),
              ),
            ],
          ),
          widget ??
              Row(
                children: [
                  if (extratitle != null)
                    Text(extratitle!, style: const TextStyle(fontSize: 14)),
                  const Icon(
                    Icons.chevron_right,
                    color: Color.fromARGB(255, 97, 97, 97),
                  ),
                ],
              ),
        ],
      ),
    );
  }
}
