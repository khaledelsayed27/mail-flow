import 'package:flutter/material.dart';

class NexusSectionTitle extends StatelessWidget {
  const NexusSectionTitle({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.grey.shade600,
          fontWeight: FontWeight.w600,
          fontSize: 13,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
