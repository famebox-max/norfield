// Purpose: S15 Listing detail screen.
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../data/fake_listing_data.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

// Amber tones from the design, not yet in app_theme.dart.
const _amber = Color(0xFF854F0B);
const _amberBox = Color(0xFFFAEEDA);

class ListingDetailScreen extends StatefulWidget {
  const ListingDetailScreen({super.key, this.listing = fakeListing});

  final Listing listing;

  @override
  State<ListingDetailScreen> createState() => _ListingDetailScreenState();
}

class _ListingDetailScreenState extends State<ListingDetailScreen> {
  bool _formOpen = false;
  bool _sent = false;

  void _notBuilt(String feature) {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.notBuiltYet(feature))));
  }

  Widget _card(List<Widget> children, {Color color = Colors.white}) =>
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: kOutline),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      );

  Widget _section(String title) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 12),
    child: Text(title, style: kHeading),
  );

  Widget _pill(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    color: color,
    child: Text(label, style: const TextStyle(fontSize: 12)),
  );

  Widget _row(String label, String value, {Color color = kText}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(child: Text(label, style: kSmall)),
        Text(value, style: TextStyle(color: color)),
      ],
    ),
  );

  Widget _factor(String label, int percent) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _row(label, '$percent%', color: kBlue),
      LinearProgressIndicator(value: percent / 100, color: kBlue),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final item = widget.listing;

    String reading(Reading r) =>
        '${r.value} ${r.good ? l10n.listingGood : l10n.listingFair}';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: l10n.listingBack,
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/marketplace'),
        ),
        title: Text(l10n.listingTitle, style: kHeading),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active, color: kBlue),
            tooltip: l10n.listingSetAlert,
            onPressed: () => _notBuilt(l10n.listingSetAlert),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.listingHeading(item.crop, item.availableKg),
              style: kHeading,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => _notBuilt(l10n.listingProfile),
                child: Text('${item.farmer} · ${item.town}, ${item.region}'),
              ),
            ),
            Text(l10n.listingListed(item.listedDaysAgo), style: kSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _pill(l10n.listingQualityPill(item.quality), kPrimaryLight),
                _pill(l10n.listingTrustPill(item.trust), kBlueLight),
                if (item.hasForecast)
                  _pill(l10n.listingForecastPill, _amberBox),
                _pill(l10n.listingFarmVerified, kBackground),
              ],
            ),
            const SizedBox(height: 12),
            _card([
              Text(
                l10n.listingPrice(
                  NumberFormat.decimalPattern(l10n.localeName)
                      .format(item.pricePerKg),
                ),
                style: kHeading,
              ),
              Text(
                l10n.listingStock(item.availableKg, item.minOrderKg),
                style: kSmall,
              ),
              Text(
                l10n.listingInStock,
                style: const TextStyle(color: kPrimary),
              ),
            ]),
            const SizedBox(height: 12),
            // Placeholder until the team supplies a licensed produce photo.
            Container(
              height: 160,
              color: kPrimaryLight,
              child: Icon(
                Icons.image_outlined,
                size: 48,
                color: kPrimary,
                semanticLabel: l10n.listingPhoto(item.crop),
              ),
            ),
            _section(l10n.listingQualityTitle),
            _card([
              Text(l10n.listingOutOf(item.quality), style: kHeading),
              Text(l10n.listingUpdated(item.updatedMinutesAgo), style: kSmall),
              const Divider(),
              _row(l10n.listingSoil, reading(item.soil)),
              _row(l10n.listingTemperature, reading(item.temperature)),
              _row(l10n.listingHumidity, reading(item.humidity)),
              _row(l10n.listingSunlight, reading(item.sunlight)),
              const Divider(),
              _row(
                l10n.listingTrend,
                '${item.trend.first} → ${item.trend.last}',
                color: kPrimary,
              ),
              SizedBox(
                height: 48,
                child: CustomPaint(painter: _TrendPainter(item.trend)),
              ),
              Text(l10n.listingQualitySource, style: kSmall),
            ]),
            if (item.hasForecast) ...[
              _section(l10n.listingForecastTitle),
              _card(color: _amberBox, [
                Text(l10n.listingWindow, style: kSmall),
                Text(item.window, style: kHeading),
                Text(
                  l10n.listingConfidence(item.confidence),
                  style: const TextStyle(color: _amber),
                ),
                const Divider(),
                _row(l10n.listingDaysLeft, l10n.listingDays(item.daysLeft)),
                _row(l10n.listingDataPoints, l10n.listingLogs(item.logs)),
                _row(
                  l10n.listingAlerted,
                  l10n.listingBuyers(item.buyersAlerted),
                ),
                Text(l10n.listingGenerated(item.forecastDays), style: kSmall),
              ]),
            ],
            _section(l10n.listingAboutTitle),
            _card([
              Text(item.farmer, style: kHeading),
              Text(
                l10n.listingMember(item.town, item.region, item.memberSince),
                style: kSmall,
              ),
              _row(
                l10n.listingSales(item.sales),
                l10n.listingTrustPill(item.trust),
                color: kBlue,
              ),
              const Divider(),
              _factor(l10n.listingCompletion, item.completion),
              _factor(l10n.listingOnTime, item.onTime),
              _factor(l10n.listingRatings, item.ratings),
              _factor(l10n.listingProfileComplete, item.profile),
            ]),
            const SizedBox(height: 20),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: kBlue),
              onPressed: () => setState(() {
                _formOpen = !_formOpen;
                _sent = false;
              }),
              icon: const Icon(Icons.chat),
              label: Text(l10n.listingContact),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => _notBuilt(l10n.listingPreOrderAlert),
              icon: const Icon(Icons.notifications_active),
              label: Text(l10n.listingPreOrderAlert),
            ),
            if (_formOpen) ...[
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: 'enquiry',
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.listingRequestType),
                items: [
                  DropdownMenuItem(
                    value: 'enquiry',
                    child: Text(l10n.listingEnquiry),
                  ),
                  DropdownMenuItem(
                    value: 'preorder',
                    child: Text(l10n.listingPreOrder),
                  ),
                ],
                onChanged: (_) {},
              ),
              const SizedBox(height: 12),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.listingMessage,
                  hintText: l10n.listingMessageHint,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: kBlue),
                onPressed: () => setState(() {
                  _formOpen = false;
                  _sent = true;
                }),
                child: Text(l10n.listingSend),
              ),
            ],
            if (_sent) ...[
              const SizedBox(height: 16),
              _card(color: kPrimaryLight, [
                Text(l10n.listingSentTitle(item.farmer)),
                const SizedBox(height: 4),
                Text(l10n.listingSentBody, style: kSmall),
              ]),
            ],
          ],
        ),
      ),
    );
  }
}

/// The quality trend line.
class _TrendPainter extends CustomPainter {
  const _TrendPainter(this.values);

  final List<int> values;

  @override
  void paint(Canvas canvas, Size size) {
    final low = values.reduce((a, b) => a < b ? a : b);
    final high = values.reduce((a, b) => a > b ? a : b);
    final range = high == low ? 1 : high - low;
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = size.width * i / (values.length - 1);
      final y = 4 + (size.height - 8) * (high - values[i]) / range;
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = kPrimary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(_TrendPainter old) => old.values != values;
}
