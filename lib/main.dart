import 'package:flutter/material.dart';
import 'Pages/login.dart';
import 'Pages/home.dart';
import 'Pages/admin.dart';

void main() {
  runApp(const Todo());
}

class Todo extends StatelessWidget {
  const Todo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo List App',
      debugShowCheckedModeBanner: false,

      // halaman pertama
      home: const login(),

      // routing halaman
      routes: {
        '/login': (context) => const login(),
        '/home': (context) => const home(),
        '/admin': (context) => const admin(),
      },
    );
  }
}