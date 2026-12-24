// Purpose: The form on the Record sale screen.
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../data/fake_sale_data.dart';
import '../l10n/app_localizations.dart';

class SaleForm extends StatefulWidget {
  const SaleForm({super.key});

  @override
  State<SaleForm> createState() => _SaleFormState();
}

class _SaleFormState extends State<SaleForm> {
  final _formKey = GlobalKey<FormState>();
  bool? _completed; // null: not saved, false: pending, true: completed

  void _save(bool completed) {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _completed = completed);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Scrollable.ensureVisible(context);
    });
  }

  Widget _banner(AppLocalizations text) {
    final done = _completed == true;
    final buyer = text.buyerOption(_buyer.name, _buyer.organisation);
    final body = done
        ? text.saleCompletedBody(
            int.parse(_quantity.text),
            buyer,
            NumberFormat.decimalPattern(text.localeName)
                .format(int.parse(_amount.text)),
          )
        : text.salePendingBody(buyer);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      color: const Color(0xFFEAF3DE),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            done ? text.saleCompletedTitle : text.salePendingTitle,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 4),
          Text(body),
          const SizedBox(height: 12),
          if (done)
            FilledButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(text.notBuiltYet(text.recordDelivery))),
              ),
              child: Text(text.recordDelivery),
            ),
          OutlinedButton(
            onPressed: () => context.go('/'),
            child: Text(text.backToListings),
          ),
        ],
      ),
    );
  }

  final _listing = fakeSaleListing;
  late AcceptedBuyer _buyer = _listing.buyers.first;
  final _quantity = TextEditingController(text: '120');
  late final _amount = TextEditingController(
    text: '${120 * _listing.pricePerKg}',
  );

  @override
  void dispose() {
    _quantity.dispose();
    _amount.dispose();
    super.dispose();
  }

  void _fillAmount(String value) {
    final kg = int.tryParse(value);
    _amount.text = kg == null || kg <= 0 ? '' : '${kg * _listing.pricePerKg}';
  }

  InputDecoration _box(String label) => InputDecoration(
    labelText: label,
    filled: true,
    fillColor: Colors.white,
    border: const OutlineInputBorder(),
    errorMaxLines: 3,
  );

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context)!;

    if (_completed == true) return _banner(text);

    return Form(
      key: _formKey,
      onChanged: () {
        if (_completed != null) setState(() => _completed = null);
      },
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_completed == false) _banner(text),
          DropdownButtonFormField<AcceptedBuyer>(
            initialValue: _buyer,
            isExpanded: true,
            decoration: _box(text.acceptedBuyer),
            items: [
              for (final buyer in _listing.buyers)
                DropdownMenuItem(
                  value: buyer,
                  child: Text(
                    text.buyerOption(buyer.name, buyer.organisation),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (buyer) => _buyer = buyer!,
          ),
          const SizedBox(height: 4),
          Text(text.acceptedBuyerHint, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _quantity,
                  keyboardType: TextInputType.number,
                  decoration: _box(text.quantityLabel),
                  onChanged: _fillAmount,
                  validator: (value) {
                    final kg = int.tryParse(value ?? '');
                    if (kg == null || kg <= 0) return text.errorQuantity;
                    if (kg > _listing.remainingKg) {
                      return text.errorQuantityTooHigh(_listing.remainingKg);
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: _amount,
                  keyboardType: TextInputType.number,
                  decoration: _box(text.amountLabel),
                  validator: (value) {
                    final amount = int.tryParse(value ?? '');
                    if (amount == null || amount <= 0) return text.errorAmount;
                    return null;
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFFEAF3DE),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text.scoresTitle,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 4),
                Text(
                  text.scoresBody(
                    _listing.qualityScore,
                    _listing.trustScore.toStringAsFixed(2),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF3B6D11),
              minimumSize: const Size(0, 48),
            ),
            onPressed: () => _save(true),
            child: Text(text.markCompleted),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _save(false),
                  child: Text(text.savePending),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.go('/'),
                  child: Text(text.cancel),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
