// Purpose: Full-screen form for one harvest alert.
import 'package:material_ui/material_ui.dart';

import '../data/fake_alerts.dart';
import '../l10n/app_localizations.dart';
import '../models/harvest_alert.dart';

class AlertFormScreen extends StatefulWidget {
  const AlertFormScreen({super.key, this.initial});

  /// The alert being edited. null means a new alert.
  final HarvestAlert? initial;

  @override
  State<AlertFormScreen> createState() => _AlertFormScreenState();
}

class _AlertFormScreenState extends State<AlertFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _quality = TextEditingController();
  final _quantity = TextEditingController();

  // 'any' means the buyer did not choose one.
  String _crop = 'any';
  String _region = 'any';
  String _trust = 'any';

  // When editing, start with the alert's current choices.
  @override
  void initState() {
    super.initState();
    final alert = widget.initial;
    if (alert == null) return;
    _crop = alert.crop;
    _region = alert.region;
    _trust = alert.minTrust?.toString() ?? 'any';
    _quality.text = alert.minQuality?.toString() ?? '';
    _quantity.text = alert.minQuantityKg?.toString() ?? '';
  }

  @override
  void dispose() {
    _quality.dispose();
    _quantity.dispose();
    super.dispose();
  }

  // Blank is allowed. Otherwise a whole number from 0 up to max.
  bool _isValid(String? text, {int? max}) {
    final value = (text ?? '').trim();
    if (value.isEmpty) return true;
    final number = int.tryParse(value);
    return number != null && number >= 0 && (max == null || number <= max);
  }

  // Sends the new alert back to the My alerts screen.
  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;

    Navigator.of(context).pop(
      HarvestAlert(
        crop: _crop,
        region: _region,
        minQuality: int.tryParse(_quality.text.trim()),
        minTrust: double.tryParse(_trust),
        minQuantityKg: int.tryParse(_quantity.text.trim()),
        status: AlertStatus.watching,
        dateLine: l10n.alertsRegisteredToday,
      ),
    );
  }

  Widget _dropdown(
    String label,
    String value,
    Map<String, String> options,
    ValueChanged<String> onChanged,
  ) => DropdownButtonFormField<String>(
    initialValue: value,
    isExpanded: true,
    decoration: InputDecoration(labelText: label),
    items: [
      for (final option in options.entries)
        DropdownMenuItem(value: option.key, child: Text(option.value)),
    ],
    onChanged: (choice) => onChanged(choice!),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const gap = SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.initial == null ? l10n.alertsFormTitle : l10n.alertsEditTitle,
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _dropdown(l10n.alertsCrop, _crop, {
                for (final crop in alertCrops) crop: crop,
                'vegetables': l10n.alertsCategory(l10n.marketVegetables),
                'roots': l10n.alertsCategory(l10n.marketRoots),
                'fruits': l10n.alertsCategory(l10n.marketFruits),
                'any': l10n.alertsAnyCrop,
              }, (choice) => _crop = choice),
              gap,
              _dropdown(l10n.alertsRegion, _region, {
                for (final region in alertRegions) region: region,
                'any': l10n.alertsAnyRegion,
              }, (choice) => _region = choice),
              gap,
              TextFormField(
                controller: _quality,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l10n.alertsQualityLabel),
                validator: (text) => _isValid(text, max: 100)
                    ? null
                    : l10n.alertsQualityError,
              ),
              gap,
              _dropdown(l10n.alertsTrustLabel, _trust, {
                'any': l10n.alertsAny,
                '3.0': '3.0+',
                '4.0': '4.0+',
                '4.5': '4.5+',
              }, (choice) => _trust = choice),
              gap,
              TextFormField(
                controller: _quantity,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.alertsQuantityLabel,
                ),
                validator: (text) =>
                    _isValid(text) ? null : l10n.alertsQuantityError,
              ),
              gap,
              FilledButton(onPressed: _save, child: Text(l10n.alertsSave)),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.alertsCancel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}