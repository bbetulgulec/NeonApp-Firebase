import 'package:flutter/material.dart';

class TitleText extends StatelessWidget {
  final String text;

  const TitleText({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.w900,
        color: Color.fromARGB(255, 2, 67, 121),
        letterSpacing: 3,
        fontSize: 20,
      ),
    );
  }
}
