//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:lab4_calendar/main.dart';
import 'package:lab4_calendar/calendar_screen.dart'; // Исправленный импорт

void main() {
  testWidgets('CalendarApp should display CalendarScreen', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CalendarApp());

    // Verify that CalendarScreen is directly displayed.
    expect(find.byType(CalendarScreen), findsOneWidget);
  });
}
