// Purpose: Checks date validation, late status and saving a delivery.
import 'package:farmlink/main.dart';
import 'package:farmlink/router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('record a delivery', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const FarmLinkApp());
    router.go('/record-delivery');
    await tester.pumpAndSettle();
    expect(find.text('On time'), findsOneWidget);

    Future<void> tap(Finder finder) async {
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    Future<void> pickDay(String field, String day) async {
      await tap(find.text(field));
      await tap(find.text(day));
      await tap(find.text('OK'));
    }

    // Delivered before the sale: not allowed.
    await pickDay('Dec 19, 2026', '18');
    await tap(find.text('Save delivery record'));
    expect(
      find.text('Delivery cannot be before the sale date.'),
      findsOneWidget,
    );
    expect(find.text('Delivery record saved'), findsNothing);

    // Expected on the 16th, delivered on the 18th.
    await pickDay('Dec 20, 2026', '16');
    expect(find.text('Late by 2 days'), findsOneWidget);

    await tap(find.text('Not delivered'));
    await tap(find.text('Save delivery record'));
    expect(find.text('Delivery record saved'), findsOneWidget);
    expect(find.textContaining('Recorded as "Not delivered"'), findsOneWidget);
  });
}
