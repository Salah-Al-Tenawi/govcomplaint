import 'package:flutter/material.dart';

class CustomDropDownButton<T> extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final T? value;
  final List<DropdownMenuItem<T>>? items;
  final ValueChanged<T?>? onChanged;
  final FormFieldValidator<T>? validator;
  final bool isExpanded;
  final bool isDense;
  final EdgeInsetsGeometry? padding;
  final InputBorder? border;
  final Color? fillColor;
  final bool filled;
  final TextStyle? textStyle;
  final double? elevation;
  final Color? dropdownColor;

  const CustomDropDownButton({
    super.key,
    this.hintText,
    this.labelText,
    this.value,
    this.items,
    this.onChanged,
    this.validator,
    this.isExpanded = false,
    this.isDense = true,
    this.padding,
    this.border,
    this.fillColor,
    this.filled = false,
    this.textStyle,
    this.elevation,
    this.dropdownColor,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items,
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        border: border ?? OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: Colors.blue, width: 2.0),
        ),
        filled: filled,
        fillColor: fillColor ?? Colors.grey[50],
        contentPadding: padding ?? const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 12.0,
        ),
        isDense: isDense,
      ),
      isExpanded: isExpanded,
      style: textStyle ?? const TextStyle(
        fontSize: 16.0,
        color: Colors.black87,
      ),
      hint: hintText != null
          ? Text(
              hintText!,
              style: TextStyle(color: Colors.grey[600]),
            )
          : null,
      icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
      iconSize: 24.0,
      elevation: elevation?.toInt() ?? 8,
      dropdownColor: dropdownColor ?? Colors.white,
      borderRadius: BorderRadius.circular(8.0),
      menuMaxHeight: 300,
    );
  }
}