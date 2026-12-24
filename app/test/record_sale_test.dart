// Purpose: Checks validation and completing a sale.
import 'package:farmlink/main.dart';
import 'package:farmlink/router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('record a sale', (tester) async {
    await tester.pumpWidget(const FarmLinkApp());
    router.go('/record-sale');
    await tester.pumpAndSettle();

    final quantity = find.widgetWithText(TextFormField, 'Quantity (kg)');

    await tester.enterText(quantity, '250');
    await tester.pumpAndSettle();
    expect(find.text('Only 200 kg remain.'), findsOneWidget);

    await tester.enterText(quantity, '100');
    await tester.pumpAndSettle();
    expect(find.text('45000'), findsOneWidget);

    final button = find.widgetWithText(FilledButton, 'Mark as completed');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.text('Sale marked as completed'), findsOneWidget);
    expect(
      find.text(
        '100 kg sold to Claire Mballa · Douala Fresh Market for 45,000 XAF.',
      ),
      findsOneWidget,
    );
  });
}
