// Purpose: Checks the produce details and contacting the farmer.
import 'package:farmlink/l10n/app_localizations.dart';
import 'package:farmlink/screens/listing_detail_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows the listing and sends a request', (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ListingDetailScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Roma Tomatoes · 200 kg'), findsOneWidget);
    expect(find.text('450 XAF / kg'), findsOneWidget);

    Future<void> tap(String label) async {
      await tester.ensureVisible(find.text(label));
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    await tap('Contact farmer');
    await tap('Send request');
    expect(find.text('Request sent to Jean Mbarga'), findsOneWidget);
  });
}