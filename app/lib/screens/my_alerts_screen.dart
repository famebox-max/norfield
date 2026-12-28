// Purpose: The buyer's harvest alerts.
import 'package:material_ui/material_ui.dart';

import '../data/fake_alerts.dart';
import '../l10n/app_localizations.dart';
import '../models/harvest_alert.dart';
import '../widgets/norfield_widgets.dart';
import 'package:go_router/go_router.dart';

class MyAlertsScreen extends StatelessWidget {
  const MyAlertsScreen({super.key, this.alerts = fakeAlerts});

  final List<HarvestAlert> alerts;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppTopBar(
        title: l10n.alertsTitle,
        onNotifications: () => context.go('/notifications'),
      ),
      bottomNavigationBar: const BuyerNavBar(index: 1),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(l10n.alertsSubtitle),
          const SizedBox(height: 16),
          if (alerts.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Column(
                children: [
                  const Icon(Icons.notifications_off_outlined, size: 48),
                  const SizedBox(height: 12),
                  Text(l10n.alertsEmptyTitle),
                  const SizedBox(height: 4),
                  Text(l10n.alertsEmptyHint, textAlign: TextAlign.center),
                ],
              ),
            )
          else
            for (final alert in alerts) _AlertCard(alert),
        ],
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard(this.alert);

  final HarvestAlert alert;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final match = alert.match;
    final (status, colour) = switch (alert.status) {
      AlertStatus.triggered => (l10n.alertsTriggered, const Color(0xFFFAEEDA)),
      AlertStatus.watching => (l10n.alertsWatching, const Color(0xFFE6F1FB)),
      AlertStatus.inactive => (l10n.alertsInactive, const Color(0xFFE8E5DC)),
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${alert.crop} · ${alert.region}', style: text.titleMedium),
            Text(alert.dateLine, style: text.bodySmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                Chip(label: Text(status), backgroundColor: colour),
                Chip(label: Text(l10n.alertsMinQuality(alert.minQuality))),
                Chip(
                  label: Text(
                    alert.minTrust == null
                        ? l10n.alertsAnyTrust
                        : l10n.alertsMinTrust('${alert.minTrust}'),
                  ),
                ),
                Chip(
                  label: Text(
                    alert.minQuantityKg == null
                        ? l10n.alertsAnyQuantity
                        : l10n.alertsMinQuantity(alert.minQuantityKg!),
                  ),
                ),
              ],
            ),
            if (match != null) ...[
              const Divider(),
              Text(l10n.alertsForecast(match.window)),
              Text(
                l10n.alertsMatch(
                  match.farmer,
                  match.town,
                  match.quality,
                  match.confidence,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
