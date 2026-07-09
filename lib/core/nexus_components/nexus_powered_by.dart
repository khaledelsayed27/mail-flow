import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class NexusPoweredBy extends StatelessWidget {
  const NexusPoweredBy({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Powered by ", style: TextStyle(color: MyColors.myGrey)),
        Image.asset('assets/images/smallLogo.png', scale: 4),

        const Text(" @2025", style: TextStyle(color: MyColors.myGrey)),
      ],
    );
  }
}
