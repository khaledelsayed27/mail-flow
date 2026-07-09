import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/provider/theme/theme_Healer.dart';
import 'package:mail_flow/features/home/presentation/pages/home_Screen.dart';
import 'package:mail_flow/features/home/widgets/drawer_Title.dart';
import 'package:mail_flow/generated/l10n.dart';

class Mydrawer extends StatelessWidget {
  const Mydrawer({super.key, required this.selectedItem});

  final String selectedItem;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Drawer(
      width: 290,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      backgroundColor: colors.backgroundColor,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 15,
                    backgroundColor: Color(0xFFE2EDF8),
                    child: Icon(Icons.alternate_email, color: MyColors.myBlue),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "MailFlow",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: colors.titleColor,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                S.of(context).Mail,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: colors.titleColor,
                ),
              ),
            ),

            const SizedBox(height: 8),

            _buildItem(
              context,
              label: S.of(context).Inbox,
              icon: Icons.inbox_outlined,
              filter: "inbox",
            ),

            _buildItem(
              context,
              label: S.of(context).Starred,
              icon: Icons.star_border_rounded,
              filter: "starred",
            ),

            _buildItem(
              context,
              label: S.of(context).Sent,
              icon: Icons.send_outlined,
              filter: "sent",
            ),

            _buildItem(
              context,
              label: S.of(context).Snoozed,
              icon: Icons.access_time_outlined,
              filter: "snoozed",
            ),

            _buildItem(
              context,
              label: S.of(context).Draft,
              icon: Icons.description_outlined,
              filter: "draft",
            ),

            const SizedBox(height: 14),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                S.of(context).More,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: colors.titleColor,
                ),
              ),
            ),

            const SizedBox(height: 8),

            _buildItem(
              context,
              label: S.of(context).Scheduled,
              icon: Icons.send_time_extension_outlined,
              filter: "scheduled",
            ),

            _buildItem(
              context,
              label: S.of(context).Spam,
              icon: Icons.report_gmailerrorred_outlined,
              filter: "spam",
            ),

            _buildItem(
              context,
              label: S.of(context).Bin,
              icon: Icons.delete_outline,
              filter: "bin",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(
    BuildContext context, {
    required String label,
    required IconData icon,
    required String filter,
  }) {
    return DrawerTitle(
      label: label,
      icon: icon,
      isSelected: selectedItem == filter,
      onTap: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => HomeScreen(selectedFilter: filter)),
        );
      },
    );
  }
}
