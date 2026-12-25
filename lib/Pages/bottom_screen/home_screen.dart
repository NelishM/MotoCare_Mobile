import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Text(
      'Welcome to MotoCare',
      style: TextStyle(
        fontFamily: 'OpenSansBold',
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
