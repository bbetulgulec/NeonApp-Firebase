import 'package:firebase_app/features/firebase_app/prentation/common/widget/textField_widget.dart';
import 'package:flutter/material.dart';

class MainAlertdaialog extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController descriptionController;

  final VoidCallback onSelectPhoto;
  final VoidCallback onUpload;

  const MainAlertdaialog({
    super.key,
    required this.nameController,
    required this.descriptionController,
    required this.onSelectPhoto,
    required this.onUpload,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Fotoğraf ve Açıklama"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton.icon(
              onPressed: onSelectPhoto,
              icon: const Icon(Icons.photo_library),
              label: const Text("Galeriden Fotoğraf Seç"),
            ),
            const SizedBox(height: 20),

            TextfieldWidget(
              controller: nameController,
              labelText: "Kullanıcı Adınız",
              validator: (value) =>
                  value!.isEmpty ? 'Kullanıcı adı gerekli' : null,
            ),
            const SizedBox(height: 10),

            TextfieldWidget(
              controller: descriptionController,
              labelText: "Fotoğraf Açıklaması",
              validator: (value) => value!.isEmpty ? 'Açıklama gerekli' : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("İptal"),
        ),
        TextButton(onPressed: onUpload, child: const Text("Yükle")),
      ],
    );
  }
}
