
import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Mundo Ghibli',

      theme: ThemeData(
        useMaterial3: true,
      ),

      home: const HomePage(),
    );
  }
}
