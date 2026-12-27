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
        (widget) => widget is BottomNavigationBar && widget.currentIndex == 0,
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
        (widget) => widget is BottomNavigationBar && widget.currentIndex == 1,
      ),
      findsOneWidget,
    );
  });
}
