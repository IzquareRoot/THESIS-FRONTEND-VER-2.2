import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spendle',
      theme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Inter',
        scaffoldBackgroundColor: const Color(0xFF16181E),
        colorScheme: ColorScheme.dark(
          primary: Color(0xFF7A74FF),
          secondary: Color(0xFF31E1FA),
          background: Color(0xFF16181E),
          surface: Color(0xFF131422),
          onSurface: Colors.white,
          error: Colors.redAccent,
        ),
      ),
      home: const LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
