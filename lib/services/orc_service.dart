import 'dart:io';

import 'package:flutter_tesseract_ocr/flutter_tesseract_ocr.dart';

class OCRService {
  Future<String> recognizeText(File imageFile) async {
    final text = await FlutterTesseractOcr.extractText(
      imageFile.path,
      language: 'rus',
      args: {
        "psm": "6",
        "preserve_interword_spaces": "1",
      },
    );
    return text;
  }
}
