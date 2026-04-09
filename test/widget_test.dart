import 'package:flutter_test/flutter_test.dart';

import 'package:energy_drink_monitor/main.dart';

void main() {
  testWidgets('App loads and shows tracker home page', (WidgetTester tester) async {
    await tester.pumpWidget(const EnergyTrackerApp());

    expect(find.text('Intake Monitor'), findsOneWidget);
    expect(find.text('Caffeine Today'), findsOneWidget);
    expect(find.text('Log Drink'), findsOneWidget);
  });
}