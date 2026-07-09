import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class NexusElevatedButtonContainer extends StatelessWidget {
  final String? label;
  final Widget? labeltext;
  final VoidCallback? onPressed;
  final Color textColor;
  final List<Color>? gradientColors;
  final Color? overlayColor;
  final Color borderColor;
  final double borderRadius;
  final EdgeInsets padding;
  final TextStyle? textStyle;

  const NexusElevatedButtonContainer({
    super.key,
    this.label,
    required this.onPressed,
    this.textColor = Colors.white,
    this.overlayColor,
    this.borderColor = Colors.transparent,
    this.borderRadius = 5,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    this.textStyle,
    this.labeltext,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          colors: gradientColors ?? MyColors().myGradientColors,
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
      ),

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(color: borderColor),
          ),
          overlayColor: overlayColor,
          padding: padding,
        ),
        onPressed: onPressed,
        child:
            labeltext ??
            Text(
              label!,
              style: textStyle ?? TextStyle(color: textColor, fontSize: 16),
            ),
      ),
    );
  }
}
