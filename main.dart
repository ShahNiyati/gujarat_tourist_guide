import 'package:flutter/material.dart';
import 'login_screen.dart';
// Remove this line: import 'database_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Remove this line: await DatabaseService().database;
  runApp(const GujaratTouristGuideApp());
}

class GujaratTouristGuideApp extends StatelessWidget {
  const GujaratTouristGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gujarat Tourist Guide',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        primaryColor: const Color(0xFFFF6B35),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF6B35),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6B35),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          ),
        ),
      ),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
