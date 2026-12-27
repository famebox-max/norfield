// Purpose: S14 Marketplace screen.
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../data/fake_listing_data.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key, this.listings = fakeListings});

  final List<Listing> listings;

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  final _search = TextEditingController();
  String _filter = 'all';
  String _sort = 'quality';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Listing> get _visible {
    final query = _search.text.trim().toLowerCase();
    final found = widget.listings.where((item) {
      final text = '${item.crop} ${item.farmer} ${item.town} ${item.region}';
      final inFilter = switch (_filter) {
        'all' => true,
        'quality80' => item.quality >= 80,
        'forecast' => item.hasForecast,
        _ => item.category == _filter,
      };
      return inFilter && text.toLowerCase().contains(query);
    }).toList();

    found.sort(
      (a, b) => switch (_sort) {
        'trust' => double.parse(b.trust).compareTo(double.parse(a.trust)),
        'price' => a.pricePerKg.compareTo(b.pricePerKg),
        _ => b.quality.compareTo(a.quality),
      },
    );
    return found;
  }

  void _notBuilt(String feature) {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.notBuiltYet(feature))));
  }

  Widget _pill(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    color: color,
    child: Text(label, style: const TextStyle(fontSize: 12)),
  );

  Widget _card(AppLocalizations l10n, Listing item) {
    void open() => context.push('/listing', extra: item);
    final price = NumberFormat.decimalPattern(l10n.localeName)
        .format(item.pricePerKg);

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: open,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.listingHeading(item.crop, item.availableKg),
                style: kHeading,
              ),
              Text('${item.farmer} · ${item.town}, ${item.region}'),
              Text(
                l10n.listingPrice(price),
                style: const TextStyle(color: kPrimary),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _pill(l10n.listingQualityPill(item.quality), kPrimaryLight),
                  _pill(l10n.listingTrustPill(item.trust), kBlueLight),
                  if (item.hasForecast)
                    _pill(l10n.listingForecastPill, kBackground),
                  _pill(l10n.listingFarmVerified, kBackground),
                ],
              ),
              if (item.hasForecast) ...[
                const SizedBox(height: 8),
                Text(l10n.marketHarvest(item.window, item.confidence)),
              ],
              const SizedBox(height: 8),
              Text(l10n.listingListed(item.listedDaysAgo), style: kSmall),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _notBuilt(l10n.marketSetAlert),
                      child: Text(l10n.marketSetAlert),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton(
                      onPressed: open,
                      child: Text(l10n.marketView),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final visible = _visible;
    final filters = {
      'all': l10n.marketAll,
      'vegetables': l10n.marketVegetables,
      'roots': l10n.marketRoots,
      'fruits': l10n.marketFruits,
      'quality80': l10n.marketQuality80,
      'forecast': l10n.marketForecastReady,
    };
    final sorts = {
      'quality': l10n.marketSortQuality,
      'trust': l10n.marketSortTrust,
      'price': l10n.marketSortPrice,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.marketplace, style: kHeading)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(l10n.marketSubtitle, style: kSmall),
          const SizedBox(height: 12),
          TextField(
            controller: _search,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: l10n.marketSearch,
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final entry in filters.entries)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(entry.value),
                      selected: _filter == entry.key,
                      onSelected: (_) => setState(() => _filter = entry.key),
                    ),
                  ),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(child: Text(l10n.marketCount(visible.length))),
              DropdownButton<String>(
                value: _sort,
                items: [
                  for (final entry in sorts.entries)
                    DropdownMenuItem(
                      value: entry.key,
                      child: Text(entry.value),
                    ),
                ],
                onChanged: (value) => setState(() => _sort = value!),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final item in visible) _card(l10n, item),
          if (visible.isEmpty) ...[
            const Icon(Icons.search_off, size: 48),
            Text(l10n.marketEmptyTitle, textAlign: TextAlign.center),
            Text(
              l10n.marketEmptyHint,
              textAlign: TextAlign.center,
              style: kSmall,
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => setState(() {
                _search.clear();
                _filter = 'all';
              }),
              child: Text(l10n.marketClear),
            ),
          ],
        ],
      ),
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (i) {
          if (i == 1) _notBuilt(l10n.marketNavAlerts);
          if (i == 2) _notBuilt(l10n.marketNavNotifications);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.storefront),
            label: l10n.marketplace,
          ),
          NavigationDestination(
            icon: const Icon(Icons.notifications_active_outlined),
            label: l10n.marketNavAlerts,
          ),
          NavigationDestination(
            icon: const Icon(Icons.notifications_outlined),
            label: l10n.marketNavNotifications,
          ),
        ],
      ),
    );
  }
}