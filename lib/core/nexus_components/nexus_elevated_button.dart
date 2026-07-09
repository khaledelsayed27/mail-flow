import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class NexusElevatedButton extends StatelessWidget {
  final String? label;
  final double fontsize;
  final Widget? labeltext;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final Color? overlayColor;
  final Color borderColor;
  final double borderRadius;
  final EdgeInsets padding;
  final TextStyle? textStyle;

  const NexusElevatedButton({
    super.key,
    this.label,
    required this.onPressed,
    this.backgroundColor = MyColors.myBlue,
    this.textColor = Colors.white,
    this.overlayColor,
    this.borderColor = Colors.transparent,
    this.borderRadius = 8,
    this.padding = const EdgeInsets.symmetric(vertical: 11),
    this.textStyle,
    this.labeltext,
    this.fontsize = 22,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: borderColor),
        ),
        overlayColor: overlayColor,
        padding: padding,
      ),
      onPressed: onPressed,

      child: Center(
        child:
            labeltext ??
            Text(
              label!,
              style:
                  textStyle ?? TextStyle(color: textColor, fontSize: fontsize),
            ),
      ),
    );
  }
}
