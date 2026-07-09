import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NexusTimePicker extends StatelessWidget {
  final String? label;
  final TimeOfDay? selectedTime;
  final void Function(TimeOfDay?) onTimeChanged;
  final String? fallbackValue;
  final String? Function(String?)? validator;
  final bool enabled;
  final bool emptysuffix;

  const NexusTimePicker({
    super.key,
    this.label,
    required this.onTimeChanged,
    this.selectedTime,
    this.fallbackValue,
    this.validator,
    this.enabled = true,
    this.emptysuffix = false,
  });

  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('hh:mm a').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(
      text:
          selectedTime != null
              ? _formatTime(selectedTime!)
              : (fallbackValue ?? ''),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null && label!.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label!,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 43, 43, 44),
                ),
              ),
              const SizedBox(height: 6),
            ],
          ),
        TextFormField(
          controller: controller,
          readOnly: true,
          enabled: enabled,
          validator: validator,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            hintText: 'Select Time',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            suffixIcon:
                emptysuffix == true
                    ? null
                    : (selectedTime != null ||
                        (fallbackValue != null && fallbackValue!.isNotEmpty))
                    ? IconButton(
                      icon: const Icon(Icons.clear, color: Colors.red),
                      onPressed:
                          enabled
                              ? () {
                                onTimeChanged(null);
                              }
                              : null,
                    )
                    : null,
          ),
          onTap: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: selectedTime ?? TimeOfDay.now(),
            );
            if (picked != null) {
              onTimeChanged(picked);
            }
          },
        ),
      ],
    );
  }
}
