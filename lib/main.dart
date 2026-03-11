import 'package:flutter/material.dart';
// import 'package:take_it_out/home.dart';
import 'package:take_it_out/presentation/widget/navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainNavigation(), // previewing navbar
    );
  }
}
