import 'package:flutter/material.dart';

class NexusCircleCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final double size;
  final Color borderColor;
  final Color activeColor;
  final Color checkColor;

  const NexusCircleCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.size = 18,
    this.borderColor = const Color(0xFFD0D0D0),
    this.activeColor = Colors.blue,
    this.checkColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged?.call(!value),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: borderColor),
          color: value ? activeColor : Colors.transparent,
        ),
        child:
            value
                ? Icon(Icons.check, size: size * 0.65, color: checkColor)
                : null,
      ),
    );
  }
}
