import 'package:flutter/material.dart';

class TextbuttonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final TextStyle? style;

  const TextbuttonWidget({
    super.key,
    this.onPressed,
    required this.text,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(color: Color.fromARGB(255, 2, 67, 121)),
      ),
    );
  }
}
