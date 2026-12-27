// Purpose: Checks that the app opens on the login screen.
import 'package:farmlink/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app opens on the login screen', (tester) async {
    await tester.pumpWidget(const FarmLinkApp());
    await tester.pumpAndSettle();

    expect(find.text('Log in to Norfield'), findsOneWidget);
  });
}
