import 'package:flutter/material.dart';

class MainAppbar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onPressed;
  final Color color;

  const MainAppbar({super.key, this.onPressed, required this.color});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: color,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Not Defteri"),
          IconButton(icon: const Icon(Icons.logout), onPressed: onPressed),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
