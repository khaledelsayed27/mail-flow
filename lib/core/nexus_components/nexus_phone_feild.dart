// import 'package:flutter/material.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:intl_phone_field/phone_number.dart';
// import 'package:nexus/constants/my_colors.dart';

// class NexusPhoneFeild extends StatelessWidget {
//   final String label;

//   final String initialCountry;
//   final void Function(PhoneNumber?)? onSaved;
//   final void Function(PhoneNumber)? onChanged;
//   final FormFieldValidator<PhoneNumber>? validator;
//   final TextStyle? labelStyle;
//   final TextStyle? textStyle;
//   final InputDecoration? decoration;
//   final EdgeInsetsGeometry? padding;

//   const NexusPhoneFeild({
//     super.key,
//     required this.label,
//     this.initialCountry = 'DE',
//     this.onSaved,
//     this.onChanged,
//     this.validator,
//     this.labelStyle,
//     this.textStyle,
//     this.decoration,
//     this.padding,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: padding ?? const EdgeInsets.only(top: 10),

//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             style:
//                 labelStyle ??
//                 const TextStyle(
//                   fontSize: 16,
//                   color: Color.fromARGB(255, 43, 43, 44),
//                 ),
//           ),
//           const SizedBox(height: 6),
//           IntlPhoneField(
//             initialCountryCode: initialCountry,
//             onSaved: onSaved,
//             onChanged: onChanged,
//             validator: validator,

//             style: textStyle ?? const TextStyle(color: Colors.black87),

//             decoration:
//                 decoration ??
//                 InputDecoration(
//                   counterText: '',
//                   hintText: '123456789',
//                   hintStyle: const TextStyle(color: MyColors.myHintColor),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   contentPadding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 12,
//                   ),
//                 ),
//           ),
//         ],
//       ),
//     );
//   }
// }
