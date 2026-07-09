import 'package:flutter/material.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';

class NexusSettingsCard extends StatelessWidget {
  const NexusSettingsCard({super.key, required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Card(
      color: colors.backgroundColorcard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.borderColor),
      ),
      elevation: 0,
      child: Column(children: children),
    );
  }
}
