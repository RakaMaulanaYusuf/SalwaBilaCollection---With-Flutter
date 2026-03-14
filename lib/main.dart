import 'package:flutter/material.dart';
// Impor jika menggunakan Google Fonts
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Salwabila',
      theme: ThemeData(
        // Konfigurasi Google Fonts (opsional untuk tipografi terbaik)
        // textTheme: GoogleFonts.openSansTextTheme(Theme.of(context).textTheme),
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
    );
  }
}