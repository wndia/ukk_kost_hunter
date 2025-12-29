import 'package:flutter/material.dart';
import 'package:kost_hunter/views/kost_page.dart';
import 'package:kost_hunter/views/login_user.dart';
import 'package:kost_hunter/views/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ngekost App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(), 
        '/login': (context) => const LoginUserPage(),
        '/dashboard': (context) => const KostPage(),
      },
    );
  }
}
