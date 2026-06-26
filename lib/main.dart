import 'package:currency_converter/currency_converter_cupertino_page.dart';
import 'package:currency_converter/currency_converter_material_page.dart';
// import 'package:currency_converter/currency_converter_material_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CupertinoApp());
}

class CupertinoApp extends StatelessWidget {
  const CupertinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyCupertinoApp();
  }
}

class MaterialApp extends StatelessWidget {
  const MaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyMaterialApp();
  }
}
