import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/strings.dart';

class NexusDecoratedContainer extends StatelessWidget {
  const NexusDecoratedContainer({
    super.key,
    required this.firstChild,
    required this.secondChild,
  });
  final Widget firstChild;
  final Widget secondChild;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 5),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: MyColors.myBlue,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: firstChild,
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
            boxShadow: [MyStrings().myBoxShadow()],
          ),
          child: secondChild,
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
