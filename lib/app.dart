import 'package:flutter/material.dart';
import 'screens/main_shell.dart';

class NewWaveApp extends StatelessWidget {
  const NewWaveApp({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFF090909);
    return MaterialApp(
      title: 'NEW WAVE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFF4F1FA),
          secondary: Color(0xFFB7A7FF),
          surface: Color(0xFF19171D),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const MainShell(),
    );
  }
}
