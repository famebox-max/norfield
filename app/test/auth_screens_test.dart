// Purpose: Checks the login and sign-up screens.
import 'package:farmlink/main.dart';
import 'package:farmlink/router.dart';
import 'package:farmlink/screens/dashboard_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:farmlink/screens/marketplace_screen.dart';

Future<void> open(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const FarmLinkApp());
  router.go('/login');
  await tester.pumpAndSettle();
}

Future<void> tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  // Waits for the fake server reply.
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

Future<void> fill(WidgetTester tester, List<String> values) async {
  for (var i = 0; i < values.length; i++) {
    await tester.enterText(find.byType(TextFormField).at(i), values[i]);
  }
}

void main() {
  testWidgets('login: empty fields show errors', (tester) async {
    await open(tester);
    await tap(tester, find.text('Log in to my account'));
    expect(find.text('Enter a valid email'), findsOneWidget);
    // The hint and the error use the same words.
    expect(find.text('Enter your password'), findsNWidgets(2));
  });

  testWidgets('login: opens the next screen', (tester) async {
    await open(tester);
    await fill(tester, ['jean@example.com', 'Test123!']);
    await tap(tester, find.text('Log in to my account'));
    expect(find.byType(DashboardScreen), findsOneWidget);
  });

  testWidgets('register: empty fields show errors', (tester) async {
    await open(tester);
    await tap(tester, find.text('Create a free account'));
    await tap(tester, find.text('Continue to details'));
    await tap(tester, find.text('Review details'));
    expect(find.text('Required'), findsNWidgets(2));
    expect(find.text('Enter a valid email'), findsOneWidget);
    expect(find.text('Enter 9 digits'), findsOneWidget);
  });

  testWidgets('register: creates an account', (tester) async {
    await open(tester);
    await tap(tester, find.text('Create a free account'));
    await tap(tester, find.text('Continue to details'));
    await fill(tester, [
      'Jean', 'Mbarga', 'jean@example.com',
      '671234567', 'Test123!', 'Test123!',
    ]);
    await tap(tester, find.text('Review details'));
    await tap(tester, find.byType(Checkbox));
    await tap(tester, find.text('Create my account'));
    expect(find.text('Account created. Please log in.'), findsOneWidget);
  });

    testWidgets('login: a buyer opens the marketplace', (tester) async {
    await open(tester);
    await tap(tester, find.text('Create a free account'));
    await tap(tester, find.byIcon(Icons.storefront_outlined));
    await tap(tester, find.text('Continue to details'));
    await fill(tester, [
      'Awa', 'Test', 'awa@example.com',
      '671234568', 'Test123!', 'Test123!',
    ]);
    await tap(tester, find.text('Review details'));
    await tap(tester, find.byType(Checkbox));
    await tap(tester, find.text('Create my account'));
    await fill(tester, ['awa@example.com', 'Test123!']);
    await tap(tester, find.text('Log in to my account'));
    expect(find.byType(MarketplaceScreen), findsOneWidget);
  });
}
