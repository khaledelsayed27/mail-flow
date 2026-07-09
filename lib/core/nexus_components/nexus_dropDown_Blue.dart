import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/nexus_components/nexus_drop_down_buttons.dart';

class NexusDropdownBlue extends StatelessWidget {
  final String? title;
  final String? hintText;
  final IconData? icon;
  final VoidCallback? onPressed;
  final Color titlecolor;
  final Color fillcolor;
  final double? dropfontsize;
  final List items;
  final String? value;
  final ValueChanged<String?> onChanged;
  final FormFieldValidator<String>? validator;
  const NexusDropdownBlue({
    super.key,
    this.title,
    required this.items,
    required this.onChanged,
    this.value,
    this.titlecolor = Colors.black,
    this.dropfontsize,
    this.icon,
    this.onPressed,
    this.hintText,
    this.fillcolor = MyColors.myLightBlue,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return NexusDropDownButtons(
      title: title,
      hintText: hintText,
      icon: icon,
      onPressed: onPressed,
      value: value,
      dropfontsize: dropfontsize,
      titlecolor: titlecolor,
      textstyleSize: 14,
      fillbool: true,
      fillcollor: fillcolor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      textstyleColor: MyColors.myBlue,
      borderColor: MyColors.myBlue,
      dropdowncolor: const Color.fromARGB(255, 143, 207, 252),
      items: items,
      onChanged: onChanged,
      validator: validator,
    );
  }
}
