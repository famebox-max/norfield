// Purpose: S19 Record sale screen.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/fake_sale_data.dart';
import '../l10n/app_localizations.dart';
import 'sale_form.dart';

// Colours from s19_record_sale.html. Move to the shared theme later.
const _primaryBox = Color(0xFFEAF3DE);
const _onPrimaryBox = Color(0xFF27500A);
const _ink = Color(0xFF1A1A18);
const _muted = Color(0xFF5F5E5A);
const _outline = Color(0xFFD3D1C7);
const _page = Color(0xFFF1EFE8);
const _soft = Color(0xFFE8E5DC);

const _small = TextStyle(fontSize: 12, color: _muted);
const _medium = TextStyle(fontSize: 14, color: _muted);

class RecordSaleScreen extends StatelessWidget {
  const RecordSaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context)!;
    const listing = fakeSaleListing;

    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: Colors.white,
        shape: const Border(bottom: BorderSide(color: _soft)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: text.backToMyListings,
          onPressed: () => context.go('/'),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text.brandName, style: _small),
            Text(
              text.recordSaleTitle,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: _ink,
              ),
            ),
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
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: _outline),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(text.activeListing, style: _small),
                            Text(
                              listing.cropName,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: _ink,
                              ),
                            ),
                            Text(
                              text.listingSummary(
                                listing.remainingKg,
                                listing.pricePerKg,
                              ),
                              style: _medium,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        color: _primaryBox,
                        child: Text(
                          text.statusActive,
                          style: const TextStyle(
                            fontSize: 12,
                            color: _onPrimaryBox,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const SaleForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
