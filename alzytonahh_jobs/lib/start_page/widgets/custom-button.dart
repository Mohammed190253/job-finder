import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final double? width;
  final double radius;
  final Color background;
  final VoidCallback? onPressed;
  final bool isUpperCase;
  final String text;
  final Color? textColor;

  const CustomButton({
    super.key,
    this.width,
    required this.radius,
    required this.background,
    required this.onPressed,
    this.isUpperCase = true,
    required this.text,
    this.textColor = Colors.white,
    Text? child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: background,
      ),
      child: MaterialButton(
        onPressed: onPressed,
        child: Text(
          isUpperCase ? text.toUpperCase() : text,
          style: TextStyle(color: textColor),
        ),
      ),
    );
  }
}
