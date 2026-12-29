import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:farmlink/screens/my_listings_screen.dart';
import 'package:farmlink/l10n/app_localizations.dart';

void main() {
  testWidgets('shows listings from fake data', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MyListingsScreen(),
      ),
    );
    expect(find.text('Roma Tomatoes · 200 kg'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Sweet Cassava · 350 kg'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Sweet Cassava · 350 kg'), findsOneWidget);
  });

  testWidgets('shows empty message when listings are empty', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MyListingsScreen(initialListings: []),
      ),
    );
    expect(find.text('No listings yet'), findsOneWidget);
  });

  testWidgets('New listing button triggers callback', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MyListingsScreen(
          initialListings: const [],
          onCreateListing: () => tapped = true,
        ),
      ),
    );
    await tester.tap(find.text('New listing').first);
    await tester.pump();
    expect(tapped, isTrue);
  });
}
