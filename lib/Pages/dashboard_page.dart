import 'package:flutter/material.dart';
import 'package:moto_care/Pages/bottom_screen/bookings_screen.dart';
import 'package:moto_care/Pages/bottom_screen/booking_form_sheet.dart';
import 'package:moto_care/Pages/bottom_screen/garage_screen.dart';
import 'package:moto_care/Pages/bottom_screen/home_screen.dart';
import 'package:moto_care/Pages/bottom_screen/workshops_screen.dart';
import 'package:moto_care/models/service_booking.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  final List<ServiceBooking> _bookings = [];

  List<Widget> get _screens => [
    HomeScreen(onFindWorkshop: () => setState(() => _selectedIndex = 1)),
    WorkshopsScreen(onBookWorkshop: _startBooking),
    BookingsScreen(
      bookings: _bookings,
      onFindWorkshop: () => setState(() => _selectedIndex = 1),
      onCancelBooking: _cancelBooking,
      onCompleteBooking: _completeBooking,
    ),
    const GarageScreen(),
  ];

  Future<void> _startBooking(
    String workshopName,
    String workshopLocation,
  ) async {
    final booking = await showModalBottomSheet<ServiceBooking>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: BookingFormSheet(
          workshopName: workshopName,
          workshopLocation: workshopLocation,
        ),
      ),
    );
    if (!mounted || booking == null) return;

    setState(() {
      _bookings.insert(0, booking);
      _selectedIndex = 2;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Booking request added.')));
  }

  void _cancelBooking(ServiceBooking booking) {
    _updateBookingStatus(booking, BookingStatus.cancelled);
  }

  void _completeBooking(ServiceBooking booking) {
    _updateBookingStatus(booking, BookingStatus.completed);
  }

  void _updateBookingStatus(ServiceBooking booking, BookingStatus status) {
    setState(() {
      final index = _bookings.indexWhere((item) => item.id == booking.id);
      if (index >= 0) {
        _bookings[index] = booking.copyWith(status: status);
      }
    });
  }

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
