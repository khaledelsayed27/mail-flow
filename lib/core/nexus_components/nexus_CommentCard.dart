// import 'package:flutter/material.dart';
// import 'package:mail_flow/core/my_colors.dart';
// import 'package:nexus_employes/constants/my_colors.dart';
// import 'package:nexus_employes/constants/strings.dart';
// import 'package:nexus_employes/generated/l10n.dart';

// class NexusCommentcard extends StatelessWidget {
//   final String title;
//   final String adminNotes;
//   final String status;
//   final VoidCallback? onTapMenu;

//   const NexusCommentcard({
//     super.key,
//     required this.title,
//     required this.adminNotes,
//     required this.status,
//     this.onTapMenu,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [MyStrings().myBoxShadow()],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // top row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Image.asset('assets/images/comment/comment.png'),

//               PopupMenuButton(
//                 icon: const Icon(Icons.more_vert),
//                 itemBuilder:
//                     (context) => [
//                       PopupMenuItem(
//                         value: 'edit',
//                         child: Text(S.of(context).Edit),
//                       ),
//                       PopupMenuItem(
//                         value: 'delete',
//                         child: Text(S.of(context).Delete),
//                       ),
//                     ],
//               ),
//             ],
//           ),

//           const SizedBox(height: 16),

//           // Title
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w500,
//               color: MyColors.myLightGrey,
//             ),
//           ),

//           const SizedBox(height: 16),

//           // Department
//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Text(
//                 'status',
//                 style: const TextStyle(color: MyColors.myBlue, fontSize: 14),
//               ),
//               Text(
//                 ': ',
//                 style: const TextStyle(color: MyColors.myBlue, fontSize: 14),
//               ),
//               Text(
//                 status,
//                 style: const TextStyle(
//                   color: MyColors.myLightGrey,
//                   fontSize: 14,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),

//           // Department
//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Text(
//                 'Admin Notes',
//                 style: const TextStyle(color: MyColors.myBlue, fontSize: 14),
//               ),
//               Text(
//                 ': ',
//                 style: const TextStyle(color: MyColors.myBlue, fontSize: 14),
//               ),
//               Text(
//                 adminNotes,
//                 style: const TextStyle(
//                   color: MyColors.myLightGrey,
//                   fontSize: 14,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
