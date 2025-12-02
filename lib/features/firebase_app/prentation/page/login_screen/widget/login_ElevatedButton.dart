import 'package:flutter/material.dart';

class LoginElevatedbutton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;

  final IconData? icon;
  const LoginElevatedbutton({
    super.key,
    this.onPressed,
    this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white),
      label: Text(text, style: TextStyle(color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 2, 67, 121),
      ),
    );
  }
}
