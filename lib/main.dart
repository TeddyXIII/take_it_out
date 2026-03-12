import 'package:flutter/material.dart';
import 'package:take_it_out/homepage.dart';
// import 'package:take_it_out/presentation/widget/navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Color.fromARGB(255, 172, 75, 189),
      ),
      home: HomePage(),
    );
  }
}
