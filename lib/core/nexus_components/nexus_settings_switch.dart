import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class NexusSettingsSwitch extends StatelessWidget {
  const NexusSettingsSwitch({
    super.key,
    this.icon,
    this.image,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });
  final Widget? image;
  final IconData? icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  @override
  Widget build(BuildContext context) {
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    return ListTile(
      leading:
          (icon == null && image == null)
              ? null
              : CircleAvatar(
                backgroundColor: Colors.blue.shade50,
                child: image ?? Icon(icon, color: Colors.blue),
              ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (subtitle != null && subtitle!.isNotEmpty)
            Text(
              subtitle!,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.white,
        activeTrackColor: MyColors.myBlue,
        inactiveThumbColor: Colors.white,
        inactiveTrackColor: const Color(0xFFDDE3EC),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
    );
  }
}
