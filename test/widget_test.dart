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

    await tester.enterText(find.byType(TextFormField).at(0), 'not-an-email');
    await tester.enterText(find.byType(TextFormField).at(1), 'any-password');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to MotoCare'), findsOneWidget);
  });
}
