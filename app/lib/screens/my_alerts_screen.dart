// Purpose: The buyer's harvest alerts.
import 'package:material_ui/material_ui.dart';

import '../data/fake_alerts.dart';
import '../data/fake_listing_data.dart';
import '../l10n/app_localizations.dart';
import '../models/harvest_alert.dart';
import '../theme/app_theme.dart';
import '../widgets/norfield_widgets.dart';
import 'package:go_router/go_router.dart';
import 'alert_form_screen.dart';

const _amberText = Color(0xFF633806);
const _amberBox = Color(0xFFFAEEDA);
const _amberBorder = Color(0xFFEF9F27);
const _grey = Color(0xFFE8E5DC);

class MyAlertsScreen extends StatefulWidget {
  const MyAlertsScreen({
    super.key,
    this.alerts = fakeAlerts,
    this.listings = fakeListings,
    this.status,
    this.onRetry,
  });

  final List<HarvestAlert> alerts;
  final List<Listing> listings;
  final StatusType? status; // Loading or error, when real data arrives.
  final VoidCallback? onRetry;

  @override
  State<MyAlertsScreen> createState() => _MyAlertsScreenState();
}

class _MyAlertsScreenState extends State<MyAlertsScreen> {
  // A copy we can change. The fake data itself stays as it is.
  late final List<HarvestAlert> _alerts = List.of(widget.alerts);
  bool _saved = false;
  AlertStatus? _filter; // null means All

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
      _filter = null;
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
    _replace(
      alert,
      _copy(alert, AlertStatus.inactive, l10n.alertsPausedToday),
    );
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
      if (listing.crop == alert.crop &&
          listing.farmer == alert.match?.farmer) {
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
      body: widget.status != null
          ? StatusMessage(widget.status!, onRetry: widget.onRetry)
          : ListView(
              padding: const EdgeInsets.all(20),
              children: _alerts.isEmpty ? _empty(l10n) : _list(l10n),
            ),
    );
  }

  Widget _newButton(AppLocalizations l10n) => FilledButton.icon(
    onPressed: _newAlert,
    icon: const Icon(Icons.add),
    label: Text(l10n.alertsNewAlert),
  );

  List<Widget> _empty(AppLocalizations l10n) => [
    const SizedBox(height: 48),
    const Icon(Icons.notifications_off_outlined, size: 48),
    const SizedBox(height: 12),
    Text(l10n.alertsEmptyTitle, textAlign: TextAlign.center),
    Text(l10n.alertsEmptyHint, textAlign: TextAlign.center),
    const SizedBox(height: 16),
    _newButton(l10n),
  ];

  int _count(AlertStatus? status) =>
      _alerts.where((a) => status == null || a.status == status).length;

  Widget _metric(String label, int value) => Expanded(
    child: AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: kSmall),
          Text('$value', style: kHeading),
        ],
      ),
    ),
  );

  List<Widget> _list(AppLocalizations l10n) {
    final visible = _alerts
        .where((a) => _filter == null || a.status == _filter)
        .toList();
    final tabs = <(AlertStatus?, String)>[
      (null, l10n.filterAll),
      (AlertStatus.triggered, l10n.alertsTriggered),
      (AlertStatus.watching, l10n.alertsWatching),
      (AlertStatus.inactive, l10n.alertsInactive),
    ];

    return [
      Text(l10n.alertsSubtitle),
      const SizedBox(height: 12),
      _newButton(l10n),
      const SizedBox(height: 12),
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
      Row(
        children: [
          _metric(l10n.alertsWatching, _count(AlertStatus.watching)),
          const SizedBox(width: 8),
          _metric(l10n.alertsTriggered, _count(AlertStatus.triggered)),
          const SizedBox(width: 8),
          _metric(l10n.alertsTotal, _count(null)),
        ],
      ),
      const SizedBox(height: 8),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final (status, label) in tabs)
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(
                  label: Text(l10n.filterCount(label, _count(status))),
                  selected: _filter == status,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _filter = status),
                ),
              ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      if (visible.isEmpty)
        Text(l10n.emptyFilterTitle, textAlign: TextAlign.center),
      for (final alert in visible)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _AlertCard(
            alert,
            listing: _listingFor(alert),
            onEdit: () => _edit(alert),
            onRemove: () => _remove(alert),
            onReactivate: () => _reactivate(alert),
          ),
        ),
    ];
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
    final match = alert.match;
    final found = listing;
    final (status, pill, pillText) = switch (alert.status) {
      AlertStatus.triggered => (l10n.alertsTriggered, _amberBox, _amberText),
      AlertStatus.watching => (l10n.alertsWatching, kBlueLight, kBlue),
      AlertStatus.inactive => (l10n.alertsInactive, _grey, kText),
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

    return AppCard(
      padding: const EdgeInsets.all(16),
      borderColor: alert.status == AlertStatus.triggered
          ? _amberBorder
          : kOutline,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$crop · $region', style: kHeading),
                    Text(alert.dateLine, style: kSmall),
                  ],
                ),
              ),
              Pill(status, bg: pill, fg: pillText),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final label in [
                alert.minQuality == null
                    ? l10n.alertsAnyQuality
                    : l10n.alertsMinQuality(alert.minQuality!),
                alert.minTrust == null
                    ? l10n.alertsAnyTrust
                    : l10n.alertsMinTrust('${alert.minTrust}'),
                alert.minQuantityKg == null
                    ? l10n.alertsAnyQuantity
                    : l10n.alertsMinQuantity(alert.minQuantityKg!),
              ])
                Pill(label, bg: _grey, fg: kText),
            ],
          ),
          if (match != null) ...[
            const SizedBox(height: 12),
            AppCard(
              color: _amberBox,
              borderColor: _amberBorder,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.alertsForecast(match.window),
                    style: const TextStyle(color: _amberText),
                  ),
                  Text(
                    l10n.alertsMatch(
                      match.farmer,
                      match.town,
                      match.quality,
                      match.confidence,
                    ),
                  ),
                  Text(l10n.alertsFarmerTrust(match.trust)),
                  const SizedBox(height: 8),
                  if (found != null)
                    FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: kBlue),
                      onPressed: () => context.push('/listing', extra: found),
                      child: Text(l10n.alertsViewListing),
                    )
                  else
                    Text(l10n.alertsListingGone),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          if (alert.status == AlertStatus.inactive)
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: kBlueLight,
                foregroundColor: kBlue,
              ),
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
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFA32D2D),
                    ),
                    onPressed: onRemove,
                    child: Text(l10n.alertsRemove),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}