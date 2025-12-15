import 'package:flutter/material.dart';
import 'navigation/main_navigation.dart';

void main() {
  runApp(const SCISApp());
}

class SCISApp extends StatelessWidget {
  const SCISApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SCIS',
      theme: ThemeData(
        fontFamily: 'Arial',
      ),
      home: const MainNavigation(),
    );
  }
}
