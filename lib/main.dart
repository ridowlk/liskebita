import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const PiketKelasApp());
}

class PiketKelasApp extends StatelessWidget {
  const PiketKelasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liskebita (Lis Kebersihan Kita)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E88E5),
          primary: const Color(0xFF1E88E5),
        ),
        fontFamily: 'Roboto',
      ),
      home: const LoginPage(),
    );
  }
}
