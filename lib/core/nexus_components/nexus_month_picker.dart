// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:month_picker_dialog/month_picker_dialog.dart';
// import 'package:nexus_employes/constants/my_colors.dart';

// class NexusMonthPicker extends StatelessWidget {
//   final String? label;
//   final DateTime? selectedDate;
//   final DateTime firstDate;
//   final DateTime lastDate;
//   final void Function(DateTime) onDateSelected;
//   final bool readOnly;
//   final TextStyle? textStyle;
//   final InputDecoration? decoration;
//   final Widget? suffixIcon;
//   final TextAlign? textalign;
//   final bool onlyYear;
//   final String format;
//   const NexusMonthPicker({
//     super.key,
//     this.label,
//     this.selectedDate,
//     required this.firstDate,
//     required this.lastDate,
//     required this.onDateSelected,
//     this.readOnly = true,
//     this.textStyle,
//     this.decoration,
//     this.suffixIcon,
//     this.textalign,
//     this.onlyYear = false,
//     this.format = 'MMMM',
//   });

//   @override
//   Widget build(BuildContext context) {
//     final controller = TextEditingController(
//       text:
//           selectedDate != null ? DateFormat(format).format(selectedDate!) : '',
//     );

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (label != null)
//           Column(
//             children: [
//               Text(label!, style: const TextStyle(fontWeight: FontWeight.w600)),
//               const SizedBox(height: 5),
//             ],
//           ),

//         TextFormField(
//           controller: controller,
//           readOnly: readOnly,
//           style: textStyle ?? const TextStyle(color: MyColors.myBlue),
//           textAlign: textalign ?? TextAlign.start,

//           decoration:
//               decoration ??
//               InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide.none,
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide.none,
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide.none,
//                 ),
//                 contentPadding: EdgeInsets.symmetric(horizontal: 10),
//                 fillColor: MyColors.myBlueBackGround,
//                 filled: true,

//                 hintText:
//                     selectedDate != null ? '$selectedDate' : 'Select Month',
//                 suffixIcon: suffixIcon,
//                 // border: OutlineInputBorder(
//                 //   borderRadius: BorderRadius.circular(6),
//                 // ),
//               ),
//           onTap: () async {
//             final picked = await showMonthPicker(
//               context: context,
//               initialDate: selectedDate ?? DateTime.now(),
//               firstDate: firstDate,
//               lastDate: lastDate,
//               onlyYear: onlyYear,
//             );
//             if (picked != null) {
//               onDateSelected(picked);
//             }
//           },
//         ),
//       ],
//     );
//   }
// }
