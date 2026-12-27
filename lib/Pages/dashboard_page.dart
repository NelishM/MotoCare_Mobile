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

  List<Widget> get _screens => [
    HomeScreen(onFindWorkshop: () => setState(() => _selectedIndex = 1)),
    const WorkshopsScreen(),
    const BookingsScreen(),
    const GarageScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE1E4E8))),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          selectedItemColor: const Color(0xFF173B63),
          unselectedItemColor: const Color(0xFF6D7A8A),
          selectedFontSize: 13,
          unselectedFontSize: 13,
          elevation: 0,
          backgroundColor: Colors.white,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.build_outlined),
              activeIcon: Icon(Icons.build),
              label: 'Workshops',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined),
              activeIcon: Icon(Icons.calendar_month),
              label: 'Bookings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.garage_outlined),
              activeIcon: Icon(Icons.garage),
              label: 'Garage',
            ),
          ],
        ),
      ),
    );
  }
}
