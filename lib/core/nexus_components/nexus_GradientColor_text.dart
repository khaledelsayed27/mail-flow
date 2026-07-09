import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:text_gradiate/text_gradiate.dart';

class NexusGradientcolorText extends StatelessWidget {
  final String text;
  final List<Color>? colors;
  const NexusGradientcolorText({super.key, required this.text, this.colors});

  @override
  Widget build(BuildContext context) {
    return TextGradiate(
      text: Text(text, style: TextStyle(fontSize: 16)),
      colors: colors ?? MyColors().myGradientColors,
      gradientType: GradientType.linear,
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
  }
}
