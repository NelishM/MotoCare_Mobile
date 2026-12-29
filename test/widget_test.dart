import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:moto_care/Pages/dashboard_page.dart';
import 'package:moto_care/Pages/login_page.dart';
import 'package:moto_care/app.dart';

void main() {
  testWidgets('app shows the MotoCare splash screen', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('MotoCare'), findsOneWidget);
    expect(find.text('Care for every ride.'), findsOneWidget);
  });

  testWidgets('login accepts any non-empty credentials and opens dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const LoginPage(),
        routes: {'/dashboard': (context) => const DashboardPage()},
      ),
    );

    await tester.enterText(find.byType(TextField).at(0), 'not-an-email');
    await tester.enterText(find.byType(TextField).at(1), 'any-password');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Hello, Nelish Maharjan'), findsOneWidget);
  });

  testWidgets('dashboard bottom navigation switches between screens', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Hello, Nelish Maharjan'), findsOneWidget);
    await tester.tap(find.text('Workshops'));
    await tester.pumpAndSettle();
    expect(
      find.byWidgetPredicate(
        (widget) => widget is BottomNavigationBar && widget.currentIndex == 1,
      ),
      findsOneWidget,
    );
    expect(find.text('Find Workshops'), findsNWidgets(2));
    await tester.enterText(find.byType(TextField), 'Lalitpur');
    await tester.pumpAndSettle();
    expect(find.textContaining('Alex Motorcycle Service'), findsOneWidget);
    expect(find.textContaining('Jay Auto Workshop'), findsNothing);

    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(
      find.byWidgetPredicate(
        (widget) => widget is BottomNavigationBar && widget.currentIndex == 2,
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Garage'));
    await tester.pumpAndSettle();
    expect(
      find.byWidgetPredicate(
        (widget) => widget is BottomNavigationBar && widget.currentIndex == 3,
      ),
      findsOneWidget,
    );
  });

  testWidgets('bookings can be viewed, cancelled, and filtered', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    await tester.tap(find.text('Workshops'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Book Service').first);
    await tester.pumpAndSettle();

    expect(find.text('Book a service'), findsOneWidget);
    await tester.ensureVisible(find.text('09:00 AM'));
    await tester.tap(find.text('09:00 AM'));
    await tester.ensureVisible(find.text('Confirm Booking'));
    await tester.tap(find.text('Confirm Booking'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Jay Auto Workshop'), findsOneWidget);
    expect(find.textContaining('Pending'), findsOneWidget);
    expect(find.textContaining('Awaiting workshop quote'), findsOneWidget);
    await tester.tap(find.text('View Details'));
    await tester.pumpAndSettle();
    expect(find.text('Booking details'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Cancel'));
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel booking').last);
    await tester.pumpAndSettle();

    expect(find.textContaining('Cancelled'), findsOneWidget);
    await tester.tap(find.text('Active'));
    await tester.pumpAndSettle();
    expect(find.text('No active bookings'), findsOneWidget);
    await tester.tap(find.text('Completed'));
    await tester.pumpAndSettle();
    expect(find.text('No completed bookings'), findsOneWidget);
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Cancelled'), findsOneWidget);
  });
}
