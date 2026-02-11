import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerWidget extends StatelessWidget {
  final void Function(File) onImagePicked;

  const ImagePickerWidget({super.key, required this.onImagePicked});

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      onImagePicked(File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: SizedBox(
            width: 240,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.photo_camera),
              label: const Text('Сделать фото'),
              onPressed: () => _pickImage(ImageSource.camera),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: SizedBox(
            width: 240,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.photo_library),
              label: const Text('Выбрать из галереи'),
              onPressed: () => _pickImage(ImageSource.gallery),
            ),
          ),
        ),
      ],
    );
  }
}
