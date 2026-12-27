// Purpose: Checks the start link, choosing stars and sending a rating.
import 'package:farmlink/main.dart';
import 'package:farmlink/router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('rate a farmer', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    Future<void> tap(Finder finder) async {
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const FarmLinkApp());
    router.go('/');
    await tester.pumpAndSettle();
    await tap(find.text('Record a sale'));
    expect(find.text('Active listing'), findsOneWidget);

    router.go('/rate-farmer');
    await tester.pumpAndSettle();
    expect(find.text('5 / 5 · Excellent'), findsOneWidget);

    await tap(find.byTooltip('3 stars'));
    expect(find.text('3 / 5 · Good'), findsOneWidget);

    await tap(find.text('Send rating'));
    expect(find.text('Thank you for rating'), findsOneWidget);
    expect(find.textContaining('You rated this sale 3 stars.'), findsOneWidget);
  });
}
