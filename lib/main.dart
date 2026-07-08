import 'package:flutter/material.dart';
import 'package:ujian_dosbim_pab/halaman/halaman_splash.dart';

void main() {
  runApp(const TokoOnlineUntagApp());
}

class TokoOnlineUntagApp extends StatelessWidget {
  const TokoOnlineUntagApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toko Online UNTAG',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.red,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: const HalamanSplash(),
    );
  }
}