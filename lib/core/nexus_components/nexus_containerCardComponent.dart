import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class NexusContainercardComponent extends StatelessWidget {
  final String icon;
  final Color? iconcolor;
  final String label;
  final double width;
  final double fontsize;
  final bool iscolumn;
  final VoidCallback ontap;
  const NexusContainercardComponent({
    super.key,
    required this.icon,
    required this.label,
    required this.ontap,
    this.width = 150,
    this.fontsize = 14,
    this.iscolumn = false,
    this.iconcolor,
  });

  @override
  Widget build(BuildContext context) {
    final content = [
      Image.asset(icon, color: iconcolor),
      const SizedBox(width: 15, height: 15),
      Text(
        label,
        style: TextStyle(
          fontSize: fontsize,
          fontWeight: FontWeight.w500,
          color: MyColors.myBlue,
        ),
      ),
    ];
    return InkWell(
      onTap: ontap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: MyColors.myLightBlue,
          borderRadius: BorderRadius.circular(16),
        ),
        child:
            iscolumn
                ? Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: content,
                )
                : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: content,
                ),
      ),
    );
  }
}
