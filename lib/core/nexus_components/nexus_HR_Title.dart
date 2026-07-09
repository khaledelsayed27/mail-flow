import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class NexusHrTitle extends StatelessWidget {
  final String? icon;
  final String title;
  final double titleFontSize;
  final String? subtitle;
  final String? extratitle;
  final Widget? widget;
  final bool isDivPresent;
  const NexusHrTitle({
    super.key,
    this.icon,
    required this.title,
    this.subtitle,
    this.extratitle,
    this.widget,
    this.titleFontSize = 14,
    this.isDivPresent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            if (icon != null)
              Row(
                children: [
                  Image.asset(icon!, color: MyColors.myBlue),
                  const SizedBox(width: 15),
                ],
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (icon == null) SizedBox(height: 5),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: titleFontSize,
                      color: MyColors.myBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  if (subtitle != null)
                    Column(
                      children: [
                        const SizedBox(height: 14),
                        Text(
                          subtitle!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color.fromARGB(204, 30, 30, 30),
                          ),
                        ),
                      ],
                    ),
                  if (icon == null) SizedBox(height: 5),
                ],
              ),
            ),
            widget ??
                Row(
                  children: [
                    if (extratitle != null)
                      Text(extratitle!, style: const TextStyle(fontSize: 14)),

                    Icon(Icons.chevron_right, color: MyColors.myGrey),
                  ],
                ),
          ],
        ),
        if (isDivPresent)
          Column(
            children: [
              const SizedBox(height: 16),
              Container(height: 1, color: Colors.grey.shade300),
            ],
          ),
        SizedBox(height: 25),
      ],
    );
  }
}
