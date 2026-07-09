import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/strings.dart';

class PersonalTile extends StatelessWidget {
  final String title;
  final String value;

  const PersonalTile({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [MyStrings().myBoxShadow()],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: MyColors.myBlue,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              color: const Color.fromARGB(255, 30, 30, 30),
            ),
          ),
        ],
      ),
    );
  }
}
