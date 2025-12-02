import 'package:flutter/material.dart';

class MainFabbutton extends StatelessWidget {
  final VoidCallback? onPressed;

  const MainFabbutton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: const Color.fromARGB(255, 2, 67, 121),
      onPressed: onPressed,
      child: Icon(Icons.add, color: Colors.white),
    );
  }
}
