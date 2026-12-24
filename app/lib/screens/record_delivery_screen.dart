// Purpose: S20 Record delivery screen.
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../data/fake_delivery_data.dart';
import '../l10n/app_localizations.dart';

// Colours from s20_record_delivery.html. Move to the shared theme later.
const _green = Color(0xFF3B6D11);
const _greenBox = Color(0xFFEAF3DE);
const _onGreenBox = Color(0xFF27500A);
const _amberBox = Color(0xFFFAEEDA);
const _onAmberBox = Color(0xFF854F0B);
const _redBox = Color(0xFFFCEBEB);
const _onRedBox = Color(0xFFA32D2D);
const _page = Color(0xFFF1EFE8);

class RecordDeliveryScreen extends StatefulWidget {
  const RecordDeliveryScreen({super.key});

  @override
  State<RecordDeliveryScreen> createState() => _RecordDeliveryScreenState();
}

class _RecordDeliveryScreenState extends State<RecordDeliveryScreen> {
  final _sale = fakeCompletedSale;
  late DateTime _expected = _sale.expectedDelivery;
  late DateTime _actual = _sale.saleDate;
  bool _delivered = true;
  bool _saved = false;
  String? _error;

  Future<void> _pick(DateTime current, ValueChanged<DateTime> onPicked) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime.utc(_sale.saleDate.year - 1),
      lastDate: DateTime.utc(DateTime.now().year + 1, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      onPicked(DateTime.utc(picked.year, picked.month, picked.day));
      _error = null;
    });
  }

  void _save(AppLocalizations text) {
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    String? error;
    if (_delivered && _actual.isBefore(_sale.saleDate)) {
      error = text.errorDeliveredBeforeSale;
    } else if (_delivered && _actual.isAfter(today)) {
      error = text.errorDeliveredInFuture;
    }
    setState(() {
      _error = error;
      _saved = error == null;
    });
  }

  Widget _card(Color color, List<Widget> children) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    ),
  );

  Widget _dateField(
    String label,
    DateTime value,
    ValueChanged<DateTime> onPicked, {
    String? error,
  }) {
    final locale = AppLocalizations.of(context)!.localeName;
    return InkWell(
      onTap: () => _pick(value, onPicked),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          errorText: error,
          errorMaxLines: 3,
          filled: true,
          fillColor: Colors.white,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        child: Text(DateFormat.yMMMd(locale).format(value)),
      ),
    );
  }

  Widget _choice(String label, IconData icon, bool value) {
    final selected = _delivered == value;
    final fill = value ? _greenBox : _redBox;
    final ink = value ? _onGreenBox : _onRedBox;
    return Expanded(
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          backgroundColor: selected ? fill : Colors.white,
          foregroundColor: selected ? ink : Colors.black87,
        ),
        onPressed: () => setState(() {
          _delivered = value;
          _error = null;
        }),
        icon: Icon(icon, size: 18),
        label: Text(label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context)!;
    final lateDays = _actual.difference(_expected).inDays;

    final String status;
    final Color fill;
    final Color ink;
    if (!_delivered) {
      (status, fill, ink) = (text.notDelivered, _redBox, _onRedBox);
    } else if (lateDays > 0) {
      (status, fill, ink) = (text.lateBy(lateDays), _amberBox, _onAmberBox);
    } else {
      (status, fill, ink) = (text.onTime, _greenBox, _onGreenBox);
    }

    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: text.backToRecordSale,
          onPressed: () => context.go('/record-sale'),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text.brandName, style: const TextStyle(fontSize: 12)),
            Text(text.recordDelivery, style: const TextStyle(fontSize: 20)),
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
                _card(Colors.white, [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(text.completedSale)),
                      Text(
                        text.statusCompleted,
                        style: const TextStyle(color: _onGreenBox),
                      ),
                    ],
                  ),
                  Text(
                    text.saleSummary(_sale.cropName, _sale.quantityKg),
                    style: const TextStyle(fontSize: 17),
                  ),
                  Text(
                    text.saleDetails(
                      _sale.buyerName,
                      NumberFormat.decimalPattern(text.localeName)
                          .format(_sale.amount),
                      DateFormat.yMMMd(text.localeName).format(_sale.saleDate),
                    ),
                  ),
                ]),
                const SizedBox(height: 20),
                if (_saved)
                  _card(_greenBox, [
                    Text(
                      text.deliverySavedTitle,
                      style: const TextStyle(fontSize: 17),
                    ),
                    const SizedBox(height: 4),
                    Text(text.deliverySavedBody(status)),
                    const SizedBox(height: 12),
                    FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: _green),
                      onPressed: () => context.go('/'),
                      child: Text(text.backToDashboard),
                    ),
                  ])
                else ...[
                  _dateField(
                    text.expectedDate,
                    _expected,
                    (date) => _expected = date,
                  ),
                  const SizedBox(height: 16),
                  Text(text.wasDelivered),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _choice(text.delivered, Icons.local_shipping, true),
                      const SizedBox(width: 8),
                      _choice(text.notDelivered, Icons.cancel, false),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (_delivered) ...[
                    _dateField(
                      text.deliveredOn,
                      _actual,
                      (date) => _actual = date,
                      error: _error,
                    ),
                    const SizedBox(height: 16),
                  ],
                  _card(fill, [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(text.calculatedStatus)),
                        Text(status, style: TextStyle(color: ink)),
                      ],
                    ),
                  ]),
                  const SizedBox(height: 20),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: _green,
                      minimumSize: const Size(0, 48),
                    ),
                    onPressed: () => _save(text),
                    child: Text(text.saveDelivery),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () => context.go('/'),
                    child: Text(text.cancel),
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
