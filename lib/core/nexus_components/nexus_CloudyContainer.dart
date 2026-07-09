// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:mail_flow/core/my_colors.dart';
// import 'package:mail_flow/core/strings.dart';
// import 'package:nexus_employes/constants/my_colors.dart';
// import 'package:nexus_employes/constants/strings.dart';
// import 'package:nexus_employes/generated/l10n.dart';

// class NexusCloudycontainer extends StatelessWidget {
//   final String title;
//   final VoidCallback onPressedCheckIn;
//   final VoidCallback onPressedSignOff;

//   const NexusCloudycontainer({
//     super.key,
//     required this.title,
//     required this.onPressedCheckIn,
//     required this.onPressedSignOff,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       margin: const EdgeInsets.symmetric(horizontal: 5),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         boxShadow: [MyStrings().myBoxShadow()],
//       ),

//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//               buildTimeNow(),

//               // Container(
//               //   padding: const EdgeInsets.all(10),
//               //   decoration: BoxDecoration(
//               //     color: MyColors.myBlue, // Blue circle bg
//               //     shape: BoxShape.circle,
//               //   ),
//               //   child: Image.asset(
//               //     'assets/images/cloudy.png',
//               //     width: 30,
//               //     height: 30,
//               //   ),
//               // ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           SizedBox(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 SizedBox(
//                   width: MediaQuery.of(context).size.width * .37,
//                   child: ElevatedButton(
//                     onPressed: onPressedCheckIn,

//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: MyColors.myBlue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: Text(
//                       S.of(context).Check_in,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   width: MediaQuery.of(context).size.width * .37,
//                   child: ElevatedButton(
//                     onPressed: onPressedSignOff,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: MyColors.myBlue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: Text(
//                       S.of(context).Check_out,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildTimeNow() {
//     final String formattedTime = DateFormat('hh:mm a').format(DateTime.now());

//     return Text(
//       formattedTime,
//       style: const TextStyle(
//         fontSize: 14,
//         color: MyColors.myGrey,
//         fontWeight: FontWeight.w500,
//       ),
//     );
//   }
// }
