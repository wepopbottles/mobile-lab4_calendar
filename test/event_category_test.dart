import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab4_calendar/main.dart';

void main() {
  final categories = <String, MaterialColor>{
    'Работа': Colors.blue,
    'Учёба': Colors.green,
    'Личное': Colors.orange,
    'Другое': Colors.purple,
  };

  for (final entry in categories.entries) {
    testWidgets('${entry.key} keeps its label and colors when saved', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(480, 1000));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(const CalendarApp());
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      final chips = find.byType(ChoiceChip);
      expect(
        tester
            .widgetList<ChoiceChip>(chips)
            .map((chip) => (chip.label as Text).data),
        categories.keys,
      );
      expect(tester.widget<ChoiceChip>(chips.first).selected, isTrue);

      final choice = find.widgetWithText(ChoiceChip, entry.key);
      await tester.tap(choice);
      await tester.pumpAndSettle();
      final chip = tester.widget<ChoiceChip>(choice);
      expect(chip.selected, isTrue);
      expect(chip.selectedColor, entry.value.shade100);

      const title = 'Тестовое событие';
      await tester.enterText(find.byType(TextFormField), title);
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();

      final card = find.widgetWithText(ListTile, title);
      final tile = tester.widget<ListTile>(card);
      expect((tile.subtitle as Text).data, endsWith(' · ${entry.key}'));
      expect((tile.leading as Icon).color, entry.value);

      final dayMarker = find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration as BoxDecoration).shape == BoxShape.circle &&
            (widget.decoration as BoxDecoration).color == entry.value,
      );
      expect(dayMarker, findsOneWidget);

      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(tester.widget<ChoiceChip>(choice).selected, isTrue);
    });
  }
}
