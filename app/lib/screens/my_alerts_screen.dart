// Purpose: The buyer's harvest alerts.
import 'package:material_ui/material_ui.dart';

import '../data/fake_alerts.dart';
import '../models/harvest_alert.dart';

class MyAlertsScreen extends StatelessWidget {
  const MyAlertsScreen({super.key, this.alerts = fakeAlerts});

  final List<HarvestAlert> alerts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My alerts')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Get notified when matching harvests are forecast.'),
          const SizedBox(height: 16),
          if (alerts.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Column(
                children: [
                  Icon(Icons.notifications_off_outlined, size: 48),
                  SizedBox(height: 12),
                  Text('No alerts yet'),
                  SizedBox(height: 4),
                  Text(
                    'Your harvest alerts will appear here.',
                    textAlign: TextAlign.center,
                  ),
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
    final text = Theme.of(context).textTheme;
    final match = alert.match;
    final (status, colour) = switch (alert.status) {
      AlertStatus.triggered => ('Triggered', const Color(0xFFFAEEDA)),
      AlertStatus.watching => ('Watching', const Color(0xFFE6F1FB)),
      AlertStatus.inactive => ('Inactive', const Color(0xFFE8E5DC)),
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
                Chip(label: Text('Quality ${alert.minQuality}+')),
                Chip(
                  label: Text(
                    alert.minTrust == null
                        ? 'Any trust'
                        : 'Trust ${alert.minTrust}+',
                  ),
                ),
                Chip(
                  label: Text(
                    alert.minQuantityKg == null
                        ? 'Any quantity'
                        : '${alert.minQuantityKg}+ kg',
                  ),
                ),
              ],
            ),
            if (match != null) ...[
              const Divider(),
              Text('Harvest forecast available · ${match.window}'),
              Text(
                '${match.farmer} · ${match.town} · '
                'Quality ${match.quality} · ${match.confidence}% conf.',
              ),
            ],
          ],
        ),
      ),
    );
  }
}
