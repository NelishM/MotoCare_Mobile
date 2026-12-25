import 'package:flutter/material.dart';

class WorkshopsScreen extends StatelessWidget {
  const WorkshopsScreen({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Text(
      'Workshops',
      style: TextStyle(
        fontFamily: 'OpenSansBold',
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
