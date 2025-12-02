import 'dart:io';
import 'package:firebase_app/features/firebase_app/prentation/common/widget/title_text.dart';
import 'package:flutter/material.dart';

class MainCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String des;
  final String docId;
  final String userId;
  final VoidCallback? onLongPressCallback;

  // YENİ PARAMETRELER:
  final bool isDeleteMode;
  final VoidCallback? onDeletePressed;

  const MainCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.des,
    required this.docId,
    required this.userId,
    this.onLongPressCallback,
    required this.isDeleteMode,
    this.onDeletePressed,
  });

  @override
  Widget build(BuildContext context) {
    final bool isUrl = imagePath.startsWith("http");

    return InkWell(
      onLongPress: onLongPressCallback,
      onTap: isDeleteMode ? onLongPressCallback : null,
      child: Card(
        elevation: 4,
        margin: EdgeInsets.all(16.0),
        child: Padding(
          padding: EdgeInsets.all(16.0),

          child: Column(
            children: [
              isUrl
                  ? Image.network(imagePath, height: 200, fit: BoxFit.cover)
                  : Image.file(File(imagePath), height: 200, fit: BoxFit.cover),

              TitleText(text: name),

              TitleText(text: des),

              if (isDeleteMode)
                Positioned(
                  top: -5,
                  right: -5,
                  child: GestureDetector(
                    onTap: onDeletePressed,
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: Color.fromARGB(255, 210, 118, 112),
                      child: Icon(
                        Icons.delete_forever,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
