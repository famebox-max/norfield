// Purpose: Checks the alerts list, saving, removing and the empty screen.
import 'package:farmlink/l10n/app_localizations.dart';
import 'package:farmlink/screens/my_alerts_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Opens the screen in a tall window so everything is built.
Future<void> _open(WidgetTester tester, Widget screen) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: screen,
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the alerts', (tester) async {
    await _open(tester, const MyAlertsScreen());

    expect(find.text('Roma Tomatoes · West Region'), findsOneWidget);
    expect(find.text('Irish Potatoes · Any region'), findsOneWidget);
    expect(find.text('Sweet Cassava · West Region'), findsOneWidget);
  });

  testWidgets('saves a new alert', (tester) async {
    await _open(tester, const MyAlertsScreen());

    await _tap(tester, find.text('New alert'));
    await _tap(tester, find.text('Save alert'));

    expect(find.text('Alert saved.'), findsOneWidget);
    expect(find.text('Any crop · Any region'), findsOneWidget);
    expect(find.text('All (4)'), findsOneWidget);
  });

  testWidgets('remove asks first, then makes it inactive', (tester) async {
    await _open(tester, const MyAlertsScreen());

    await _tap(tester, find.text('Remove').first);
    expect(find.text('Are you sure?'), findsOneWidget);
    await _tap(tester, find.text('Remove').last);

    expect(find.text('Inactive (2)'), findsOneWidget);
  });

  testWidgets('shows the empty screen', (tester) async {
    await _open(tester, const MyAlertsScreen(alerts: []));

    expect(find.text('You have no alerts yet.'), findsOneWidget);
    expect(find.text('New alert'), findsOneWidget);
  });
}