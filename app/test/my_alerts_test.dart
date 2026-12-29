// Purpose: Checks that alerts and the empty message are shown.
import 'package:farmlink/l10n/app_localizations.dart';
import 'package:farmlink/screens/my_alerts_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget screen) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: screen,
);

void main() {
  testWidgets('shows the alerts', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(const MyAlertsScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Roma Tomatoes · West Region'), findsOneWidget);
    expect(find.text('Irish Potatoes · Any region'), findsOneWidget);
    expect(find.text('Sweet Cassava · West Region'), findsOneWidget);
    expect(find.text('No alerts yet'), findsNothing);
  });

  testWidgets('shows the empty message', (tester) async {
    await tester.pumpWidget(_app(const MyAlertsScreen(alerts: [])));
    await tester.pumpAndSettle();

    expect(find.text('You have no alerts yet.'), findsOneWidget);
    expect(find.byType(Card), findsNothing);
  });
}
