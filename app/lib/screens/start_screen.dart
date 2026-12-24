// Purpose: First screen the user sees (empty for now).
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.appTitle)),
      // Temporary link for testing. Remove when the dashboard exists.
      body: Center(
        child: TextButton(
          onPressed: () => context.go('/record-sale'),
          child: Text(AppLocalizations.of(context)!.recordSaleTitle),
        ),
      ),
    );
  }
}
