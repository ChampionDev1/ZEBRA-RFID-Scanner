import 'package:flutter/material.dart';
import 'package:scalex_rfid_scanner/core/constants/app_strings.dart';
import 'package:scalex_rfid_scanner/core/theme/app_theme.dart';
import 'package:scalex_rfid_scanner/features/auth/presentation/pages/login_page.dart';
import 'package:scalex_rfid_scanner/features/home/home_page.dart';
import 'package:scalex_rfid_scanner/features/home/audit/presentation/audit_page.dart';
import 'package:scalex_rfid_scanner/features/home/move/presentation/move_page.dart';
import 'package:scalex_rfid_scanner/features/home/lookup/presentation/lookup_page.dart';
import 'package:scalex_rfid_scanner/features/home/locate/presentation/locate_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/': (context) => const HomePage(),
        '/audit': (context) => const AuditPage(),
        '/move': (context) => const MovePage(),
        '/lookup': (context) => const LookupPage(),
        '/locate': (context) => const LocatePage(),
      }
    );
  }
}
