import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/moto_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MotoProvider(),
      child: const MotoPediaApp(),
    ),
  );
}

class MotoPediaApp extends StatelessWidget {
  const MotoPediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MotoPedia',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D1117),
      ),
      home: const HomeScreen(),
    );
  }
}