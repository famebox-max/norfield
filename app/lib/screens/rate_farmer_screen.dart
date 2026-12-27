// Purpose: S21 Rate farmer screen (the buyer rates the farmer).
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../data/fake_rating_data.dart';
import '../l10n/app_localizations.dart';

// Colours from s21_rate_seller.html. Move to the shared theme later.
const _blue = Color(0xFF185FA5);
const _greenBox = Color(0xFFEAF3DE);
const _onGreenBox = Color(0xFF27500A);
const _amber = Color(0xFF854F0B);
const _page = Color(0xFFF1EFE8);

class RateFarmerScreen extends StatefulWidget {
  const RateFarmerScreen({super.key});

  @override
  State<RateFarmerScreen> createState() => _RateFarmerScreenState();
}

class _RateFarmerScreenState extends State<RateFarmerScreen> {
  final _sale = fakeSaleToRate;
  int _stars = 5;
  bool _sent = false;

  void _notBuilt(AppLocalizations text, String feature) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(text.notBuiltYet(feature))));
  }

  Widget _card(Color color, Widget child) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(8),
    ),
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context)!;
    final words = [
      text.ratingPoor,
      text.ratingFair,
      text.ratingGood,
      text.ratingVeryGood,
      text.ratingExcellent,
    ];
    final initials = _sale.farmerName.split(' ').map((part) => part[0]).join();

    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: text.backToNotifications,
          onPressed: () => _notBuilt(text, text.notifications),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text.brandName, style: const TextStyle(fontSize: 12)),
            Text(text.rateTitle, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _card(
                  Colors.white,
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: _greenBox,
                        foregroundColor: _onGreenBox,
                        child: Text(initials),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _sale.farmerName,
                              style: const TextStyle(fontSize: 17),
                            ),
                            Text(
                              text.rateSummary(
                                _sale.cropName,
                                _sale.quantityKg,
                                NumberFormat.decimalPattern(text.localeName)
                                    .format(_sale.amount),
                              ),
                            ),
                            Text(
                              text.completedOn(
                                DateFormat.yMMMd(text.localeName)
                                    .format(_sale.saleDate),
                              ),
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                if (_sent)
                  _card(
                    _greenBox,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          text.ratingThanks,
                          style: const TextStyle(fontSize: 17),
                        ),
                        const SizedBox(height: 4),
                        Text(text.ratingSentBody(_stars, _sale.farmerName)),
                        const SizedBox(height: 12),
                        FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: _blue),
                          onPressed: () => _notBuilt(text, text.marketplace),
                          child: Text(text.backToMarketplace),
                        ),
                      ],
                    ),
                  )
                else ...[
                  _card(
                    Colors.white,
                    Column(
                      children: [
                        Text(
                          text.rateQuestion(_sale.farmerName),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var star = 1; star <= 5; star++)
                              IconButton(
                                tooltip: text.starCount(star),
                                iconSize: 32,
                                color: _amber,
                                onPressed: () => setState(() => _stars = star),
                                icon: Icon(
                                  star <= _stars
                                      ? Icons.star
                                      : Icons.star_border,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          text.ratingValue(_stars, words[_stars - 1]),
                          style: const TextStyle(fontSize: 17, color: _amber),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: text.commentLabel,
                      hintText: text.commentHint,
                      hintMaxLines: 3,
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: Colors.white,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    text.trustNote,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: _blue,
                      minimumSize: const Size(0, 48),
                    ),
                    onPressed: () => setState(() => _sent = true),
                    child: Text(text.sendRating),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () => _notBuilt(text, text.notifications),
                    child: Text(text.notNow),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
