import 'package:flutter/material.dart';

class NexusDivider extends StatelessWidget {
  final String title;
  final Color backgroundColor;
  final Color textColor;
  final Color dividerColor;
  final double dividerThickness;

  const NexusDivider({
    super.key,
    required this.title,
    this.backgroundColor = Colors.white,
    this.textColor = const Color.fromARGB(255, 71, 84, 103),
    this.dividerColor = const Color.fromARGB(255, 71, 84, 103),
    this.dividerThickness = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: dividerColor.withValues(alpha: 0.9),
            thickness: dividerThickness,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            title,
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: Divider(
            color: dividerColor.withValues(alpha: 0.9),
            thickness: dividerThickness,
          ),
        ),
      ],
    );
  }
}
