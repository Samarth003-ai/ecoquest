import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const EcoQuestApp());
}

class EcoQuestApp extends StatelessWidget {
  const EcoQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoQuest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0A1F14),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF2AFF7A),
          surface: Color(0xFF0F2D1E),
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: Color(0xFF0F2D1E),
          contentTextStyle: TextStyle(color: Color(0xFFD4F5E0)),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
