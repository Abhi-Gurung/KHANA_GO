import 'package:flutter/material.dart';
import 'package:khana_go/screens/login_screen.dart';

class KhanaGoApp extends StatelessWidget {
  const KhanaGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "KhanaGo",
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF7622),
          primary: const Color(0xFFFF7622),
          surface: const Color(0xFFFFFDFC),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFDFC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF0F0F0),
          centerTitle: true,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
