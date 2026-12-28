
import 'package:flutter/material.dart';
import 'signinpage.dart';
import 'loginpage.dart';

void main() {
  runApp(const ReWindApp());
}

class ReWindApp extends StatelessWidget {
  const ReWindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ReWind',
      debugShowCheckedModeBanner: false,
      home: const SignInPage(),
      routes: {
        '/login': (context) => const LoginPage(),
      },
    );
  }
}
