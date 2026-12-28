import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:farmlink/data/fake_listing_form_data.dart';
import 'package:farmlink/screens/listing_form_screen.dart';

void main() {
  testWidgets('shows error when required quantity is empty', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ListingFormScreen()));

    final qtyField = find.widgetWithText(TextFormField, 'Quantity (kg)');
    await tester.enterText(qtyField, '');
    await tester.tap(find.text('Continue to photo'));
    await tester.pump();

    expect(find.text('Quantity is required.'), findsOneWidget);
  });

  testWidgets('save returns to My listings with draft', (tester) async {
    ListingDraft? returnedDraft;
    var returnedPublished = false;

    await tester.pumpWidget(
      MaterialApp(
        home: ListingFormScreen(
          onSavedReturnToListings: (draft, {required publish}) {
            returnedDraft = draft;
            returnedPublished = publish;
          },
        ),
      ),
    );

    await tester.tap(find.text('Continue to photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue to pricing'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Preview listing'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Publish listing'));
    await tester.pumpAndSettle();

    expect(returnedDraft, isNotNull);
    expect(returnedDraft!.cropType, 'Roma Tomatoes');
    expect(returnedPublished, isTrue);
  });
}
