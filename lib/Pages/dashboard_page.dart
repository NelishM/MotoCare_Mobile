import 'package:flutter/material.dart';
import 'package:moto_care/Pages/bottom_screen/bookings_screen.dart';
import 'package:moto_care/Pages/bottom_screen/garage_screen.dart';
import 'package:moto_care/Pages/bottom_screen/home_screen.dart';
import 'package:moto_care/Pages/bottom_screen/workshops_screen.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    HomeScreen(),
    WorkshopsScreen(),
    BookingsScreen(),
    GarageScreen(),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('MotoCare')),
    body: IndexedStack(index: _selectedIndex, children: _screens),
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: _selectedIndex,
      selectedItemColor: const Color(0xFF4A90E2),
      onTap: (index) => setState(() => _selectedIndex = index),
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.build), label: 'Workshops'),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_month),
          label: 'Bookings',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.garage), label: 'Garage'),
      ],
    ),
  );
}
