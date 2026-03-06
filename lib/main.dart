import 'package:flutter/material.dart';

void main() {
  runApp(const TodoMockupApp());
}

class TodoMockupApp extends StatelessWidget {
  const TodoMockupApp({super.key});

  @override
  Widget build(BuildContext context) {
    const accentBlue = Color(0xFF2A1CFF);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To Do List',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFCFCFCF),
        colorScheme: ColorScheme.fromSeed(seedColor: accentBlue),
        useMaterial3: true,
      ),
      home: const TodoMockupPage(),
    );
  }
}

class TodoMockupPage extends StatelessWidget {
  const TodoMockupPage({super.key});

  static const Color _accentBlue = Color(0xFF2A1CFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Container(
                height: 28,
                color: _accentBlue,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Icon(
                        Icons.menu,
                        color: Colors.black87,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'TO DO LIST',
                style: TextStyle(
                  color: _accentBlue,
                  fontWeight: FontWeight.w700,
                  fontSize: 40,
                  letterSpacing: 1,
                ),
              ),
              const Spacer(),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    color: _accentBlue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Colors.black,
                    size: 34,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 26,
                color: _accentBlue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
