import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Inventory App',
      theme: ThemeData(
        // اللون الأساسي تركواز (Teal)
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.grey[50], // خلفية أبيض في رمادي خفيف
        useMaterial3: false,
      ),
      home: const HomePage(),
    );
  }
}