// Purpose: Checks the listings, the search and opening one listing.
import 'package:farmlink/main.dart';
import 'package:farmlink/router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows listings and opens one', (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const FarmLinkApp());
    router.go('/marketplace');
    await tester.pumpAndSettle();
    expect(find.text('3 listings found'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'mango');
    await tester.pumpAndSettle();
    expect(find.text('No listings match your filters'), findsOneWidget);

    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Plantain · 150 kg'));
    await tester.pumpAndSettle();
    expect(find.text('Listing detail'), findsOneWidget);
    expect(find.text('Plantain · 150 kg'), findsOneWidget);
  });
}