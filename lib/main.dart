import 'package:flutter/material.dart';
import 'package:flutter_application_4/currency_converter_material_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(  
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
    
  }
}
// Materialapp and scafold and center and text is a widget tree where
// the MaterialApp is the root, and scaffold and center and text is
// sub roots