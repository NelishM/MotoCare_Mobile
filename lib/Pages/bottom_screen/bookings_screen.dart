import 'package:flutter/material.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Text(
      'Bookings',
      style: TextStyle(
        fontFamily: 'OpenSansBold',
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
