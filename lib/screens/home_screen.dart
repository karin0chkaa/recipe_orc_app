import 'dart:io';
import 'package:flutter/material.dart';
import 'package:recipe_ocr_app/services/orc_service.dart';
import '../widgets/image_picker_widget.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? _selectedImage;
  String _recognizedText = '';
  bool _isProcessing = false;
  final OCRService ocrService = OCRService();

  void _onImagePicked(File image) async {
    setState(() {
      _selectedImage = image;
      _recognizedText = '';
      _isProcessing = true;
    });

    final text = await ocrService.recognizeText(image);

    setState(() {
      _recognizedText = text;
      _isProcessing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Распознавание рецептов')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ImagePickerWidget(onImagePicked: _onImagePicked),
            const SizedBox(height: 20),
            if (_selectedImage != null)
              Image.file(_selectedImage!, height: 200),
            const SizedBox(height: 20),
            _isProcessing
                ? CircularProgressIndicator()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _recognizedText.isEmpty
                            ? 'Распознанный текст появится здесь'
                            : _recognizedText,
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
