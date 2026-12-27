// Purpose: Checks the notification filters and "Mark all read".
import 'package:farmlink/l10n/app_localizations.dart';
import 'package:farmlink/screens/notifications_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('filters and marks all as read', (tester) async {
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: NotificationsScreen(),
      ),
    );
    await tester.pumpAndSettle();

    Future<void> tap(String label) async {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    const matched = 'Harvest forecast matched your alert';
    const welcome = 'Welcome to Norfield';

    await tap('System (1)');
    expect(find.text(welcome), findsOneWidget);
    expect(find.text(matched), findsNothing);

    await tap('Harvest alerts (3)');
    expect(find.text(matched), findsOneWidget);
    expect(find.text(welcome), findsNothing);

    await tap('Unread (2)');
    expect(find.text(matched), findsOneWidget);
    expect(find.text('Alert registered'), findsNothing);

    await tap('Mark all read');
    expect(find.text('Unread (0)'), findsOneWidget);
    expect(find.text('Nothing in this filter'), findsOneWidget);
  });
}