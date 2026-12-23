// Purpose: Checks that the app opens on the start screen.
import 'package:farmlink/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app opens on the start screen', (tester) async {
    await tester.pumpWidget(const FarmLinkApp());
    await tester.pumpAndSettle();

    expect(find.text('FarmLink Intelligence'), findsOneWidget);
  });
}
