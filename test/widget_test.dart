import 'package:flutter_test/flutter_test.dart';
import 'package:moto_care/app.dart';

void main() {
  testWidgets('app shows the MotoCare splash screen', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('MotoCare'), findsOneWidget);
    expect(find.text('Care for every ride.'), findsOneWidget);
  });
}
