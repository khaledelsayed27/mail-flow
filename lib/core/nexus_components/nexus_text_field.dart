import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class NexusTextField extends StatelessWidget {
  const NexusTextField({
    super.key,
    this.title,
    this.hintText,
    this.onSaved,
    this.validator,
    this.keyboard,
    this.suffixText,
    this.padding,
    this.iscolumnpresent,
    this.ontap,
    this.controller,
    this.titlecolor = MyColors.myGrey,
    this.hintcolor = MyColors.myHintColor,
    this.bordercolor = const Color(0xFF000000),
    this.textfilledcolor = const Color.fromARGB(202, 61, 59, 59),
    this.initialvalue,
    this.maxlines = 1,
    this.isborder = true,
    this.hintsize,
    this.contentpadding,
    this.textAlign = TextAlign.start,
    this.prifixIcon,
    this.suffixIcon,
    this.obsecureText = false,
    this.filled = false,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.borderRadius = 8,
    this.borderColor = const Color(0xFF000000),
    this.fillColor = MyColors.myBackGround,
  });
  final String? title;
  final String? initialvalue;
  final Color titlecolor;
  final Color hintcolor;
  final Color bordercolor;
  final Color textfilledcolor;
  final String? hintText;
  final String? suffixText;
  final IconData? prifixIcon;
  final IconData? suffixIcon;
  final Function(String?)? onSaved;
  final String? Function(String?)? validator;
  final TextInputType? keyboard;
  final EdgeInsetsGeometry? padding;
  final bool? iscolumnpresent;
  final bool isborder;
  final bool obsecureText;
  final VoidCallback? ontap;
  final TextEditingController? controller;
  final int maxlines;
  final double? hintsize;
  final EdgeInsetsGeometry? contentpadding;
  final TextAlign textAlign;
  final bool? filled;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final double borderRadius;
  final Color borderColor;
  final Color fillColor;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Column(
              children: [
                Text(title!, style: TextStyle(fontSize: 16, color: titlecolor)),
                SizedBox(height: 4),
              ],
            ),
          TextFormField(
            textAlign: textAlign,
            initialValue: initialvalue,
            controller: controller,
            onTap: ontap,
            onSaved: onSaved,
            maxLines: maxlines,
            obscureText: obsecureText,
            validator:
                validator ??
                (value) {
                  if (value!.trim().isEmpty) {
                    return '';
                  }
                  return null;
                },

            style: TextStyle(color: textfilledcolor),
            keyboardType: keyboard ?? TextInputType.text,
            decoration: InputDecoration(
              prefixIcon:
                  prifixIcon != null
                      ? Icon(prifixIcon, color: hintcolor)
                      : null,
              suffixIcon:
                  suffixIcon != null
                      ? Icon(suffixIcon, color: hintcolor)
                      : null,
              suffix: Text(
                suffixText ?? '',
                style: TextStyle(color: Colors.black),
              ),
              hintText: hintText,
              hintStyle: TextStyle(color: hintcolor, fontSize: hintsize),
              fillColor: fillColor,
              filled: filled,
              border:
                  border ??
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius),
                    borderSide: BorderSide(
                      color: borderColor, // blue border
                      width: 1.5,
                    ),
                  ),
              enabledBorder:
                  enabledBorder ??
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: borderColor, width: 1.5),
                  ),
              focusedBorder:
                  focusedBorder ??
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: borderColor, width: 2),
                  ),
              contentPadding:
                  contentpadding ??
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
