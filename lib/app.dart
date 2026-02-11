import 'package:flutter/material.dart';
import 'package:recipe_ocr_app/screens/home_screen.dart';

class RecipeOCRApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe OCR',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: HomeScreen(),
    );
  }
}
