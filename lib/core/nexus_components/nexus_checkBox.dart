import 'package:flutter/material.dart';

class NexusCheckbox extends StatelessWidget {
  final bool? value;
  final String title;
  final ValueChanged<bool?> onChanged;
  final Color cardColor;
  final Color shadowColor;
  final double borderRadius;
  final ListTileControlAffinity controlAffinity;

  const NexusCheckbox({
    super.key,
    required this.value,
    required this.title,
    required this.onChanged,
    this.cardColor = const Color.fromARGB(242, 255, 255, 255),
    this.shadowColor = const Color.fromARGB(150, 158, 158, 158),
    this.borderRadius = 5.0,
    this.controlAffinity = ListTileControlAffinity.leading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
        color: cardColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: CheckboxListTile(
        value: value,
        onChanged: onChanged,
        title: Text(title),
        controlAffinity: controlAffinity,
      ),
    );
  }
}
