import 'package:flutter/material.dart';
import 'package:salex/features/home/presentation/pages/home.dart';

import 'core/theme/app_theme.dart';
import 'core/utils/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dynamic Form Engine',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const Home(),
    );
  }
}
