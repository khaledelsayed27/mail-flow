import 'package:flutter/material.dart';

class NexusDropDownButtons extends StatelessWidget {
  final String? title;
  final String? hintText;
  final String? value;
  final List items;
  final ValueChanged<String?> onChanged;
  final VoidCallback? onPressed;
  final IconData? icon;
  final FormFieldValidator<String>? validator;
  final VoidCallback? onClear;
  final EdgeInsetsGeometry? padding;
  final Color titlecolor;
  final Color hintcolor;
  final Color textstyleColor;
  final Color? dropcolor;
  final Color? dropdowncolor;
  final Color? fillcollor;
  final Color borderColor;
  final bool? fillbool;
  final double titlesize;
  final double height;
  final double width;
  final double? dropfontsize;
  final double borderRadius;
  final double textstyleSize;
  final CrossAxisAlignment crossAxisAlignment;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;

  const NexusDropDownButtons({
    super.key,
    this.title,
    this.hintText,
    required this.items,
    required this.onChanged,
    this.value,
    this.validator,
    this.onClear,
    this.padding,
    this.titlecolor = const Color.fromARGB(255, 43, 43, 44),
    this.textstyleColor = Colors.black,
    this.hintcolor = const Color.fromARGB(126, 61, 59, 59),
    this.titlesize = 16,
    this.height = double.infinity,
    this.width = double.infinity,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.borderRadius = 8,
    this.dropfontsize,
    this.dropcolor,
    this.fillcollor,
    this.fillbool,
    this.dropdowncolor,
    this.onPressed,
    this.icon,
    this.textstyleSize = 16,
    this.borderColor = const Color(0xFF000000),
    this.border,
    this.enabledBorder,
    this.focusedBorder,
  });

  @override
  Widget build(BuildContext context) {
    // Handle null or empty items list
    if (items.isEmpty) {
      return Padding(
        padding: padding ?? const EdgeInsets.only(top: 10),
        child: Column(
          crossAxisAlignment: crossAxisAlignment,
          children: [
            if (title != null && icon != null)
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (title != null)
                        Text(
                          title!,
                          style: TextStyle(
                            fontSize: titlesize,
                            color: titlecolor,
                          ),
                        ),
                      if (icon != null)
                        InkWell(
                          onTap: onPressed,
                          child: Icon(icon, color: titlecolor),
                        ),
                      //IconButton(onPressed: onPressed, icon: Icon(icon)),
                    ],
                  ),
                  const SizedBox(height: 5),
                ],
              ),
            if (title != null && icon == null)
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title!,
                        style: TextStyle(
                          fontSize: titlesize,
                          color: titlecolor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                ],
              ),
            DropdownButtonFormField<String>(
              value: null,
              validator:
                  validator ??
                  (val) {
                    if (val == null) return '';
                    return null;
                  },
              dropdownColor: dropdowncolor,
              decoration: InputDecoration(
                constraints: BoxConstraints(maxHeight: height, maxWidth: width),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                hintText: hintText ?? 'No items',
                fillColor: fillcollor,
                filled: fillbool,
                hintStyle: TextStyle(color: hintcolor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(borderRadius),
                ),
              ),
              items: [],
              onChanged: null,
            ),
          ],
        ),
      );
    }

    // Check if the current value exists in the items
    String? safeValue = value;
    if (value != null &&
        !(items.any(
          (item) => item != null && item['id']?.toString() == value,
        ))) {
      safeValue = null; // Reset to null if value doesn't exist in items
      //log('Value $value not found in $title dropdown items, resetting to null');
    }

    return Padding(
      padding: padding ?? const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: crossAxisAlignment,
        children: [
          if (title != null && icon != null)
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (title != null)
                      Text(
                        title!,
                        style: TextStyle(
                          fontSize: titlesize,
                          color: titlecolor,
                        ),
                      ),
                    if (icon != null)
                      InkWell(
                        onTap: onPressed,
                        child: Icon(icon, color: titlecolor),
                      ),
                    //IconButton(onPressed: onPressed, icon: Icon(icon)),
                  ],
                ),
                const SizedBox(height: 5),
              ],
            ),
          if (title != null && icon == null)
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title!,
                      style: TextStyle(fontSize: titlesize, color: titlecolor),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
              ],
            ),
          DropdownButtonFormField<String>(
            value: safeValue,
            validator:
                validator ??
                (val) {
                  if (val == null) return '';
                  return null;
                },

            dropdownColor: dropdowncolor,
            style: TextStyle(
              color: textstyleColor,
              fontSize: textstyleSize,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              constraints: BoxConstraints(maxHeight: height, maxWidth: width),
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              hintText: hintText,
              fillColor: fillcollor,
              filled: fillbool,
              hintStyle: TextStyle(color: hintcolor),
              border:
                  border ??
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius),
                    borderSide: BorderSide(
                      color: borderColor, // blue border
                      width: 1.5,
                    ),
                  ),
              enabledBorder:
                  enabledBorder ??
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: borderColor, width: 1.5),
                  ),
              focusedBorder:
                  focusedBorder ??
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: borderColor, width: 2),
                  ),
              suffixIcon:
                  safeValue != null && onClear != null
                      ? IconButton(
                        icon: const Icon(Icons.clear, size: 15),
                        onPressed: onClear,
                      )
                      : null,
            ),
            isExpanded: true,
            items:
                items.map((item) {
                  return DropdownMenuItem<String>(
                    value: item['id'].toString(),
                    child: Text(
                      item['name'],
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: dropfontsize,
                        color: dropcolor,
                      ),
                    ),
                  );
                }).toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
