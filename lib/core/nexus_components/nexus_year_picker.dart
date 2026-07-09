// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:nexus_employes/constants/my_colors.dart';

// class NexusYearPicker extends StatelessWidget {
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
//   final String format;
//   final EdgeInsetsGeometry? padding;

//   const NexusYearPicker({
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
//     this.format = 'yyyy',
//     this.padding,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final controller = TextEditingController(
//       text:
//           selectedDate != null ? DateFormat(format).format(selectedDate!) : '',
//     );

//     return Padding(
//       padding: padding ?? const EdgeInsets.only(top: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (label != null)
//             Column(
//               children: [
//                 Text(
//                   label!,
//                   style: const TextStyle(
//                     //fontWeight: FontWeight.w600,
//                     fontSize: 16,
//                     color: MyColors.myBlue,
//                   ),
//                 ),
//                 const SizedBox(height: 5),
//               ],
//             ),

//           TextFormField(
//             controller: controller,
//             readOnly: readOnly,
//             style: textStyle ?? const TextStyle(color: MyColors.myBlue),
//             textAlign: textalign ?? TextAlign.start,

//             decoration:
//                 decoration ??
//                 InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                     borderSide: BorderSide.none,
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                     borderSide: BorderSide.none,
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                     borderSide: BorderSide.none,
//                   ),
//                   contentPadding: const EdgeInsets.symmetric(horizontal: 10),
//                   fillColor: MyColors.myBackGround,
//                   filled: true,
//                   hintText:
//                       selectedDate != null ? '$selectedDate' : 'Select Year',
//                   hintStyle: const TextStyle(
//                     color: MyColors.myHintColor,
//                     fontSize: 16,
//                   ),
//                   suffixIcon: suffixIcon,
//                 ),
//             onTap: () async {
//               final picked = await showDatePicker(
//                 context: context,
//                 initialDate: selectedDate ?? DateTime.now(),
//                 firstDate: firstDate,
//                 lastDate: lastDate,
//                 initialDatePickerMode: DatePickerMode.year,
//               );

//               if (picked != null) {
//                 onDateSelected(DateTime(picked.year));
//               }
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
