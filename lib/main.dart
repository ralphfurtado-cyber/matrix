import 'package:flutter/material.dart';
import 'screens/login_flow.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MatrixApp());
}

class MatrixApp extends StatelessWidget {
  const MatrixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Matrix',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const LoginMobileScreen(),
    );
  }
}
