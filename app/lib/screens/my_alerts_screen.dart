// Purpose: The buyer's harvest alerts.
import 'package:material_ui/material_ui.dart';

import '../data/fake_alerts.dart';
import '../data/fake_listing_data.dart';
import '../l10n/app_localizations.dart';
import '../models/harvest_alert.dart';
import '../widgets/norfield_widgets.dart';

import 'package:go_router/go_router.dart';

import 'alert_form_screen.dart';

class MyAlertsScreen extends StatefulWidget {
  const MyAlertsScreen({
    super.key,
    this.alerts = fakeAlerts,
    this.listings = fakeListings,
  });

  final List<HarvestAlert> alerts;
  final List<Listing> listings;

  @override
  State<MyAlertsScreen> createState() => _MyAlertsScreenState();
}

class _MyAlertsScreenState extends State<MyAlertsScreen> {
  // A copy we can change. The fake data itself stays as it is.
  late final List<HarvestAlert> _alerts = List.of(widget.alerts);
  bool _saved = false;

  Future<void> _newAlert() async {
    final alert = await Navigator.of(context).push<HarvestAlert>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const AlertFormScreen(),
      ),
    );
    if (alert == null || !mounted) return; // The buyer cancelled.
    setState(() {
      _alerts.insert(0, alert);
      _saved = true;
    });
  }

  Future<void> _edit(HarvestAlert alert) async {
    final changed = await Navigator.of(context).push<HarvestAlert>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => AlertFormScreen(initial: alert),
      ),
    );
    if (changed == null || !mounted) return;
    _replace(alert, changed);
    setState(() => _saved = true);
  }

  Future<void> _remove(HarvestAlert alert) async {
    final l10n = AppLocalizations.of(context)!;
    final sure = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l10n.alertsAreYouSure),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l10n.alertsCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l10n.alertsRemove),
          ),
        ],
      ),
    );
    if (sure != true || !mounted) return;
    _replace(alert, _copy(alert, AlertStatus.inactive, l10n.alertsPausedToday));
  }

  void _reactivate(HarvestAlert alert) {
    final l10n = AppLocalizations.of(context)!;
    _replace(
      alert,
      _copy(alert, AlertStatus.watching, l10n.alertsRegisteredToday),
    );
  }

  // Same choices, new status. The old forecast is not kept.
  HarvestAlert _copy(HarvestAlert a, AlertStatus status, String dateLine) =>
      HarvestAlert(
        crop: a.crop,
        region: a.region,
        minQuality: a.minQuality,
        minTrust: a.minTrust,
        minQuantityKg: a.minQuantityKg,
        status: status,
        dateLine: dateLine,
      );

  // The listing that triggered this alert, or null if it is gone.
  Listing? _listingFor(HarvestAlert alert) {
    for (final listing in widget.listings) {
      if (listing.crop == alert.crop && listing.farmer == alert.match?.farmer) {
        return listing;
      }
    }
    return null;
  }

  // Puts the new version where the old one was.
  void _replace(HarvestAlert old, HarvestAlert updated) =>
      setState(() => _alerts[_alerts.indexOf(old)] = updated);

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
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _newAlert,
            icon: const Icon(Icons.add),
            label: Text(l10n.alertsNewAlert),
          ),
          if (_saved)
            Card(
              color: const Color(0xFFEAF3DE),
              child: ListTile(
                leading: const Icon(Icons.check_circle),
                title: Text(l10n.alertsSaved),
                trailing: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() => _saved = false),
                ),
              ),
            ),
          const SizedBox(height: 16),
          if (_alerts.isEmpty)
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
            for (final alert in _alerts)
              _AlertCard(
                alert,
                listing: _listingFor(alert),
                onEdit: () => _edit(alert),
                onRemove: () => _remove(alert),
                onReactivate: () => _reactivate(alert),
              ),
        ],
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard(
    this.alert, {
    required this.listing,
    required this.onEdit,
    required this.onRemove,
    required this.onReactivate,
  });

  final HarvestAlert alert;
  final Listing? listing;
  final VoidCallback onEdit;
  final VoidCallback onRemove;
  final VoidCallback onReactivate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final match = alert.match;
    final found = listing;
    final (status, colour) = switch (alert.status) {
      AlertStatus.triggered => (l10n.alertsTriggered, const Color(0xFFFAEEDA)),
      AlertStatus.watching => (l10n.alertsWatching, const Color(0xFFE6F1FB)),
      AlertStatus.inactive => (l10n.alertsInactive, const Color(0xFFE8E5DC)),
    };

    // Turns the saved choice into words.
    final crop = switch (alert.crop) {
      'any' => l10n.alertsAnyCrop,
      'vegetables' => l10n.alertsCategory(l10n.marketVegetables),
      'roots' => l10n.alertsCategory(l10n.marketRoots),
      'fruits' => l10n.alertsCategory(l10n.marketFruits),
      _ => alert.crop,
    };
    final region = alert.region == 'any' ? l10n.alertsAnyRegion : alert.region;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$crop · $region', style: text.titleMedium),
            Text(alert.dateLine, style: text.bodySmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                Chip(label: Text(status), backgroundColor: colour),
                Chip(
                  label: Text(
                    alert.minQuality == null
                        ? l10n.alertsAnyQuality
                        : l10n.alertsMinQuality(alert.minQuality!),
                  ),
                ),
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
              Text(l10n.alertsFarmerTrust(match.trust)),
              if (found != null)
                TextButton(
                  onPressed: () => context.push('/listing', extra: found),
                  child: Text(l10n.alertsViewListing),
                )
              else
                Text(l10n.alertsListingGone),
            ],
            const SizedBox(height: 12),
            if (alert.status == AlertStatus.inactive)
              FilledButton(
                onPressed: onReactivate,
                child: Text(l10n.alertsReactivate),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onEdit,
                      child: Text(l10n.alertsEdit),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onRemove,
                      child: Text(l10n.alertsRemove),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
