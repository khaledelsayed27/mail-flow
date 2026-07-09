// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:nexus_employes/constants/my_colors.dart';
// import 'package:nexus_employes/generated/l10n.dart';

// class NexusDatePicker extends StatelessWidget {
//   final String? title;
//   final DateTime? selectedDate;
//   final DateTime firstDate;
//   final DateTime lastDate;
//   final void Function(DateTime) onDateSelected;
//   final bool readOnly;
//   final TextStyle? textStyle;
//   final InputDecoration? decoration;
//   final Widget? suffixIcon;
//   final TextAlign? textAlign;
//   final DatePickerMode datemood;
//   final String format;
//   final Color titleColor;
//   final String? Function(DateTime?)? validator;
//   final bool reset;
//   final bool? filled;
//   final InputBorder? border;
//   final InputBorder? enabledBorder;
//   final InputBorder? focusedBorder;
//   final double borderRadius;
//   final Color borderColor;

//   const NexusDatePicker({
//     super.key,
//     this.title,
//     this.selectedDate,
//     required this.firstDate,
//     required this.lastDate,
//     required this.onDateSelected,
//     this.readOnly = true,
//     this.textStyle,
//     this.decoration,
//     this.suffixIcon,
//     this.textAlign,
//     this.datemood = DatePickerMode.day,
//     this.format = 'yyyy-MM-dd',
//     this.titleColor = Colors.grey,
//     this.validator,
//     this.reset = false,
//     this.filled = false,
//     this.border,
//     this.enabledBorder,
//     this.focusedBorder,
//     this.borderRadius = 8,
//     this.borderColor = const Color(0xFF000000),
//   });

//   @override
//   Widget build(BuildContext context) {
//     return FormField<DateTime>(
//       initialValue: selectedDate,
//       validator: validator,
//       builder: (FormFieldState<DateTime> field) {
//         if (reset && field.value != null) {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             field.reset();
//           });
//         }

//         final controller = TextEditingController(
//           text:
//               field.value != null
//                   ? DateFormat(format).format(field.value!)
//                   : '',
//         );

//         return Padding(
//           padding: const EdgeInsets.only(top: 10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               /// TITLE
//               if (title != null)
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title!,
//                       style: TextStyle(fontSize: 16, color: titleColor),
//                     ),
//                     const SizedBox(height: 5),
//                   ],
//                 ),

//               // DATE
//               TextFormField(
//                 controller: controller,
//                 readOnly: readOnly,
//                 style: textStyle ?? const TextStyle(color: Colors.black87),
//                 textAlign: textAlign ?? TextAlign.start,
//                 decoration: (decoration ??
//                         InputDecoration(
//                           hintText: S.of(context).Select_Date,
//                           suffixIcon: suffixIcon,
//                           suffixIconColor: const Color.fromARGB(
//                             255,
//                             90,
//                             125,
//                             146,
//                           ),
//                           filled: filled,
//                           fillColor: MyColors.myBackGround,
//                           border:
//                               border ??
//                               OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(
//                                   borderRadius,
//                                 ),
//                                 borderSide: BorderSide(
//                                   color: borderColor, // blue border
//                                   width: 1.5,
//                                 ),
//                               ),
//                           enabledBorder:
//                               enabledBorder ??
//                               OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                                 borderSide: BorderSide(
//                                   color: borderColor,
//                                   width: 1.5,
//                                 ),
//                               ),
//                           focusedBorder:
//                               focusedBorder ??
//                               OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                                 borderSide: BorderSide(
//                                   color: borderColor,
//                                   width: 2,
//                                 ),
//                               ),
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 12,
//                           ),
//                         ))
//                     .copyWith(errorText: field.errorText),
//                 onTap: () async {
//                   final picked = await showDatePicker(
//                     context: context,
//                     initialDate: field.value ?? DateTime.now(),
//                     firstDate: firstDate,
//                     lastDate: lastDate,
//                     initialDatePickerMode: datemood,
//                   );

//                   if (picked != null) {
//                     field.didChange(picked);
//                     onDateSelected(picked);
//                   }
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
