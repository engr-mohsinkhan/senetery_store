// lib/main.dart
import 'package:flutter/material.dart';
import 'package:hardware_store/spashscreen.dart';
import 'home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HardwareStoreApp());
}

class HardwareStoreApp extends StatelessWidget {
  const HardwareStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hardware & Plumbing Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A3C5E),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: SplashScreen()
    );
  }
}