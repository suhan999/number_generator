// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:number_generator/app.dart';
import 'package:number_generator/models/dashboard_model.dart';

void main() {
  test('generated numbers are always different', () {
    final model = DashboardModel();

    for (var i = 0; i < 100; i++) {
      final numbers = model.generateNumber();
      expect(numbers.num1, isNot(numbers.num2));
    }
  });

  testWidgets('number game renders and reset works', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Choose the greater number'), findsOneWidget);
    expect(find.text('Correct: 0'), findsOneWidget);
    expect(find.text('Incorrect: 0'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsNWidgets(3));

    await tester.tap(find.text('Reset'));
    await tester.pump();

    expect(find.text('Correct: 0'), findsOneWidget);
    expect(find.text('Incorrect: 0'), findsOneWidget);
  });
}
