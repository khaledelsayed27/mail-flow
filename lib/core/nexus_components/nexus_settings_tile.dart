import 'package:flutter/material.dart';

class NexusSettingsTile extends StatelessWidget {
  const NexusSettingsTile({
    super.key,
    this.icon,
    this.image,
    required this.title,
    this.trailing,
    this.subtitle,
    this.showDivider = true,
  });
  final IconData? icon;
  final Widget? image;
  final String title;
  final Widget? trailing;
  final String? subtitle;
  final bool showDivider;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blue.shade50,
            child: image ?? Icon(icon, color: Colors.blue),
          ),
          title: Text(title),
          subtitle:
              subtitle != null
                  ? Text(subtitle!, style: const TextStyle(color: Colors.blue))
                  : null,
          trailing: trailing,
        ),
        if (showDivider == true) Divider(height: 1, indent: 18, endIndent: 18),
      ],
    );
  }
}
