import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType? type;
  final String label;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixPressed;
  final String? Function(String?)? validate;
  final bool isPassword;
  final bool isEnabled;
  final void Function(String)? onSubmit;
  final void Function(String)? onChanged;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.type,
    required this.label,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixPressed,
    this.validate,
    this.isPassword = false,
    this.isEnabled = true,
    this.onSubmit,
    this.onChanged,
    void Function()? toggleVisibility,
    int? maxLines,
    InputDecoration? decoration,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      obscureText: isPassword,
      enabled: isEnabled,
      validator: validate,
      onFieldSubmitted: onSubmit,
      onChanged: onChanged,
      style: TextStyle(color: Colors.black), // Text color
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey[600]), // Label color
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey[600]) : null,
        suffixIcon: suffixIcon != null
            ? IconButton(
          icon: Icon(suffixIcon, color: Colors.grey[600]),
          onPressed: onSuffixPressed,
        )
            : null,
        // White background
        filled: true,
        fillColor: Colors.white,
        // Border customization
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5), // Light gray border
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.blue, width: 2.0), // Highlighted border
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.red, width: 1.5), // Error border
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.red, width: 2.0), // Focused error border
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
      ),
    );
  }
}