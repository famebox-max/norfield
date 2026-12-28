// Purpose: Smoke tests verifying each Norfield screen renders cleanly.
import 'package:farmlink/screens/dashboard_screen.dart';
import 'package:farmlink/screens/farm_form_screen.dart';
import 'package:farmlink/screens/forecast_screen.dart';
import 'package:farmlink/screens/my_farms_screen.dart';
import 'package:farmlink/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:farmlink/l10n/app_localizations.dart';

Widget _wrap(Widget screen) {
  return MaterialApp(
    theme: buildTheme(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: screen,
  );
}

void main() {
  testWidgets('DashboardScreen renders', (tester) async {
    await tester.pumpWidget(_wrap(const DashboardScreen()));
    await tester.pumpAndSettle();

    expect(find.byType(DashboardScreen), findsOneWidget);
  });

  testWidgets('MyFarmsScreen renders', (tester) async {
    await tester.pumpWidget(_wrap(const MyFarmsScreen()));
    await tester.pumpAndSettle();

    expect(find.byType(MyFarmsScreen), findsOneWidget);
  });

  testWidgets('FarmFormScreen renders for a new farm', (tester) async {
    await tester.pumpWidget(_wrap(const FarmFormScreen(farmId: null)));
    await tester.pumpAndSettle();

    expect(find.byType(FarmFormScreen), findsOneWidget);
    expect(find.text('Norfield'), findsOneWidget);
  });

  testWidgets('ForecastScreen renders', (tester) async {
    await tester.pumpWidget(_wrap(const ForecastScreen()));
    await tester.pumpAndSettle();

    expect(find.byType(ForecastScreen), findsOneWidget);
    expect(find.text('Norfield'), findsOneWidget);
  });
}
