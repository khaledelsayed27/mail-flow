// import 'package:flutter/material.dart';
// import 'package:nexus_employes/constants/my_colors.dart';
// import 'package:nexus_employes/generated/l10n.dart';

// class NexusNavigationbar extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;

//   const NexusNavigationbar({
//     super.key,
//     required this.currentIndex,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final items = [
//       _NavItem('assets/images/navBar/home.png', S.of(context).Home),
//       _NavItem('assets/images/navBar/attendance.png', S.of(context).Attendance),
//       _NavItem('assets/images/navBar/requests.png', S.of(context).Requests),
//     ];

//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(20),
//           topRight: Radius.circular(20),
//         ),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 6,
//             offset: Offset(0, -2),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: List.generate(items.length, (index) {
//           final item = items[index];
//           final selected = index == currentIndex;

//           return GestureDetector(
//             onTap: () => onTap(index),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 AnimatedContainer(
//                   duration: Duration(milliseconds: 250),
//                   padding: EdgeInsets.all(selected ? 10 : 6),
//                   decoration: BoxDecoration(
//                     color: selected ? MyColors.myBlue : Colors.transparent,
//                     borderRadius: BorderRadius.circular(14),
//                     boxShadow:
//                         selected
//                             ? [
//                               BoxShadow(
//                                 color: const Color.fromARGB(106, 33, 149, 243),
//                                 blurRadius: 12,
//                               ),
//                             ]
//                             : [],
//                   ),
//                   child: Image.asset(
//                     item.icon,
//                     color: selected ? Colors.white : Colors.grey[600],
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   item.label,
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: selected ? MyColors.myBlue : Colors.grey[600],
//                   ),
//                 ),
//                 if (selected)
//                   Padding(
//                     padding: const EdgeInsets.only(top: 6),
//                     child: Container(
//                       height: 3,
//                       width: 40,
//                       decoration: BoxDecoration(
//                         color: Colors.black87,
//                         borderRadius: BorderRadius.circular(2),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }

// class _NavItem {
//   final String icon;
//   final String label;
//   _NavItem(this.icon, this.label);
// }
