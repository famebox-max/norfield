import 'package:material_ui/material_ui.dart';
import '../data/fake_listing_form_data.dart';

class ListingFormScreen extends StatefulWidget {
  const ListingFormScreen({
    super.key,
    this.initialEditMode = false,
    this.initialDraft,
    this.onSavedReturnToListings,
  });

  final bool initialEditMode;
  final ListingDraft? initialDraft;
  final void Function(ListingDraft savedDraft, {required bool publish})?
      onSavedReturnToListings;

  @override
  State<ListingFormScreen> createState() => _ListingFormScreenState();
}

class _ListingFormScreenState extends State<ListingFormScreen> {
  static const _photoUrl =
      'https://lh3.googleusercontent.com/aida/ALJJyrC8JFVzpGMbfo5VDFmQOmnuHVZ7gxtbP9F0vmvZbwVqMR68C3ET0CX6qpFqKuWBlbT5cu5Lv9EHrW_DVUpnBw-VwQipiMBYuj3SFzUAThZe6PJTlBZy_tQbkZzoGuA6AWzgxCACDA3DtSiJ4ZE5ML-wYvpdljI3alJe_DARQ-RdPWEH5HwULPsbADUBcUezZbxhg_CSktPs8fyhks5Fj8fc_mUs0leG3pUJUepIBluyGneyCPKGjvg3_hyWshzBVA';

  final _step1Key = GlobalKey<FormState>();
  final _step3Key = GlobalKey<FormState>();

  late bool _isEditMode;
  int _step = 1;

  late String _cropType;
  late String _farmId;
  late final TextEditingController _qtyController;
  late DateTime _availableFrom;
  late final TextEditingController _descController;
  late final TextEditingController _priceController;
  late final TextEditingController _minOrderController;

  String? _validationBannerError;

  @override
  void initState() {
    super.initState();
    _isEditMode = widget.initialEditMode;
    final draft = widget.initialDraft ??
        (_isEditMode
            ? FakeListingFormData.existingEditDraft
            : FakeListingFormData.initialNewDraft);

    _cropType = draft.cropType;
    _farmId = draft.farmId;
    _qtyController = TextEditingController(
      text: draft.quantityKg > 0 ? draft.quantityKg.toStringAsFixed(0) : '',
    );
    _availableFrom = draft.availableFrom;
    _descController = TextEditingController(text: draft.description);
    _priceController = TextEditingController(
      text: draft.pricePerKgXaf > 0 ? draft.pricePerKgXaf.toString() : '',
    );
    _minOrderController = TextEditingController(
      text: draft.minOrderKg > 0 ? draft.minOrderKg.toString() : '',
    );
  }

  @override
  void dispose() {
    _qtyController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _minOrderController.dispose();
    super.dispose();
  }

  FarmOption get _selectedFarm => FakeListingFormData.farms.firstWhere(
        (f) => f.id == _farmId,
        orElse: () => FakeListingFormData.farms.first,
      );

  String? _validatePositive(String? raw, {required String label}) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return '$label is required.';
    final value = num.tryParse(trimmed);
    if (value == null || value <= 0) return 'Enter a valid $label greater than 0.';
    return null;
  }

  bool _validateCurrentStep() {
    if (_step == 1) {
      final ok = _step1Key.currentState?.validate() ?? false;
      setState(() {
        _validationBannerError =
            ok ? null : 'Please complete all required produce details.';
      });
      return ok;
    }
    if (_step == 3) {
      final ok = _step3Key.currentState?.validate() ?? false;
      setState(() {
        _validationBannerError =
            ok ? null : 'Please complete price and minimum order fields.';
      });
      return ok;
    }
    return true;
  }

  void _goToStep(int target) {
    if (target > _step && !_validateCurrentStep()) return;
    setState(() {
      _validationBannerError = null;
      _step = target.clamp(1, 4);
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _availableFrom,
      firstDate: DateTime(2025, 1, 1),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked != null) {
      setState(() => _availableFrom = picked);
    }
  }

  void _toggleEditMode() {
    setState(() {
      _isEditMode = !_isEditMode;
      if (_isEditMode && widget.initialDraft == null) {
        final edit = FakeListingFormData.existingEditDraft;
        _cropType = edit.cropType;
        _farmId = edit.farmId;
        _qtyController.text = edit.quantityKg.toStringAsFixed(0);
        _availableFrom = edit.availableFrom;
        _descController.text = edit.description;
        _priceController.text = edit.pricePerKgXaf.toString();
        _minOrderController.text = edit.minOrderKg.toString();
      }
    });
  }

  void _save({required bool publish}) {
    final step1Valid = _step == 1 ? (_step1Key.currentState?.validate() ?? false) : true;
    final qtyOk = _validatePositive(_qtyController.text, label: 'Quantity (kg)') == null;
    final priceOk =
        _validatePositive(_priceController.text, label: 'Price per kg') == null;
    final minOk =
        _validatePositive(_minOrderController.text, label: 'Min order') == null;

    if (!step1Valid || !qtyOk || !priceOk || !minOk) {
      setState(() {
        _validationBannerError =
            'Required fields are missing. Fix highlighted fields before saving.';
        if (!qtyOk) {
          _step = 1;
        } else if (!priceOk || !minOk) {
          _step = 3;
        }
      });
      return;
    }

    final draft = ListingDraft(
      id: widget.initialDraft?.id ?? (_isEditMode ? '#LST-104' : null),
      cropType: _cropType,
      farmId: _selectedFarm.id,
      quantityKg: double.parse(_qtyController.text.trim()),
      availableFrom: _availableFrom,
      description: _descController.text.trim(),
      pricePerKgXaf: int.parse(_priceController.text.trim()),
      minOrderKg: int.parse(_minOrderController.text.trim()),
      isPublished: publish,
    );

    if (widget.onSavedReturnToListings != null) {
      widget.onSavedReturnToListings!(draft, publish: publish);
      return;
    }

    // Default go_router / Navigator return to My listings
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(draft);
    } else {
      Navigator.of(context).pushReplacementNamed('/my-listings', arguments: draft);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          tooltip: 'Back to My Listings',
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              Navigator.of(context).pushReplacementNamed('/my-listings');
            }
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Norfield', style: theme.textTheme.labelSmall),
            Text(
              _isEditMode ? 'Edit listing' : 'New listing',
              style: theme.textTheme.titleMedium,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: _toggleEditMode,
            child: Text(_isEditMode ? 'New mode' : 'Edit mode'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (_isEditMode) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: colorScheme.primary),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'This listing is live. Buyers can see it now.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      widget.initialDraft?.id ?? '#LST-104',
                      style: const TextStyle(fontFamily: 'Red Hat Mono'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          _StepProgressBar(step: _step),
          const SizedBox(height: 20),
          if (_validationBannerError != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: colorScheme.error),
              ),
              child: Row(
                children: [
                  Icon(Icons.error_outline, color: colorScheme.onErrorContainer),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _validationBannerError!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          switch (_step) {
            1 => _buildStep1(theme),
            2 => _buildStep2(theme),
            3 => _buildStep3(theme),
            _ => _buildStep4(theme),
          },
        ],
      ),
    );
  }

  Widget _buildStep1(ThemeData theme) {
    final dateStr =
        '${_availableFrom.year.toString().padLeft(4, '0')}-${_availableFrom.month.toString().padLeft(2, '0')}-${_availableFrom.day.toString().padLeft(2, '0')}';

    return Form(
      key: _step1Key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<String>(
                    isExpanded: true,
                    initialValue: _cropType,
                    decoration: const InputDecoration(labelText: 'Crop type'),
                    items: FakeListingFormData.cropTypes
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _cropType = val);
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    isExpanded: true,
                    initialValue: _farmId,
                    decoration: const InputDecoration(labelText: 'Farm'),
                    items: FakeListingFormData.farms
                        .map(
                          (f) => DropdownMenuItem(
                            value: f.id,
                            child: Text(
                              '${f.name} (Quality ${f.qualityScore}/100)',
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _farmId = val);
                    },
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Quality score is pulled automatically from this farm's verified logs.",
                    style: theme.textTheme.labelSmall,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _qtyController,
                          keyboardType: TextInputType.number,
                          decoration:
                              const InputDecoration(labelText: 'Quantity (kg)'),
                          validator: (v) =>
                              _validatePositive(v, label: 'Quantity'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InkWell(
                          onTap: _pickDate,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Available from',
                              suffixIcon: Icon(Icons.calendar_today, size: 18),
                            ),
                            child: Text(dateStr),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => _goToStep(2),
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Continue to photo'),
          ),
        ],
      ),
    );
  }

  Widget _buildStep2(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Product photo', style: theme.textTheme.labelLarge),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    _photoUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      height: 180,
                      color: theme.colorScheme.surfaceContainer,
                      alignment: Alignment.center,
                      child: const Icon(Icons.image_outlined, size: 40),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'JPG or PNG up to 5 MB. Required before publishing.',
                  style: theme.textTheme.labelSmall,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Description (optional)',
                    hintText:
                        'Freshly harvested Roma tomatoes, sorted and packed in 25 kg crates...',
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => _goToStep(1),
                child: const Text('Back'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: () => _goToStep(3),
                child: const Text('Continue to pricing'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep3(ThemeData theme) {
    final farm = _selectedFarm;
    final cs = theme.colorScheme;

    return Form(
      key: _step3Key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Price per kg (XAF)',
                          ),
                          validator: (v) =>
                              _validatePositive(v, label: 'Price per kg'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _minOrderController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Min order (kg)',
                          ),
                          validator: (v) =>
                              _validatePositive(v, label: 'Min order'),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 28),
                  Text(
                    'Automatically attached by Norfield',
                    style: theme.textTheme.labelLarge,
                  ),
                  const SizedBox(height: 12),
                  _ScoreTile(
                    title: 'Verified quality score',
                    subtitle: '${farm.qualityUpdatedLabel} Â· Read-only',
                    value: '${farm.qualityScore} / 100',
                    background: cs.primaryContainer,
                    foreground: cs.onPrimaryContainer,
                  ),
                  const SizedBox(height: 8),
                  _ScoreTile(
                    title: 'Farmer trust score',
                    subtitle: '${farm.salesCount} completed sales Â· Read-only',
                    value: '${farm.trustScore.toStringAsFixed(2)} / 5.0',
                    background: cs.secondaryContainer,
                    foreground: cs.onSecondaryContainer,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: cs.tertiaryContainer,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.event_available,
                          size: 20,
                          color: cs.onTertiaryContainer,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            farm.forecastSummary,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: cs.onTertiaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _goToStep(2),
                  child: const Text('Back'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () => _goToStep(4),
                  child: const Text('Preview listing'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStep4(ThemeData theme) {
    final farm = _selectedFarm;
    final qty = _qtyController.text.trim().isEmpty
        ? '200'
        : _qtyController.text.trim();
    final price = _priceController.text.trim().isEmpty
        ? '450'
        : _priceController.text.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Buyer marketplace preview', style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                _photoUrl,
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  height: 140,
                  color: theme.colorScheme.surfaceContainer,
                  alignment: Alignment.center,
                  child: const Icon(Icons.image_outlined, size: 36),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '$_cropType Â· $qty kg',
                            style: theme.textTheme.titleSmall,
                          ),
                        ),
                        Chip(label: Text('Quality ${farm.qualityScore}')),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${farm.name} Â· Trust ${farm.trustScore.toStringAsFixed(2)}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$price XAF/kg',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => _save(publish: false),
                child: const Text('Save as draft'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: () => _save(publish: true),
                child: const Text('Publish listing'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StepProgressBar extends StatelessWidget {
  const _StepProgressBar({required this.step});

  final int step;

  static const _labels = {
    1: 'Step 1 of 4 - Produce details',
    2: 'Step 2 of 4 - Photo & description',
    3: 'Step 3 of 4 - Pricing & scores',
    4: 'Step 4 of 4 - Review & publish',
  };

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _labels[step] ?? _labels[1]!,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: cs.onPrimaryContainer,
                  ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: cs.primaryContainer,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'Draft',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: cs.onPrimaryContainer,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(4, (i) {
            final active = (i + 1) <= step;
            return Expanded(
              child: Container(
                height: 8,
                margin: EdgeInsets.only(right: i < 3 ? 6 : 0),
                decoration: BoxDecoration(
                  color: active ? cs.primary : cs.surfaceContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _ScoreTile extends StatelessWidget {
  const _ScoreTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.background,
    required this.foreground,
  });

  final String title;
  final String subtitle;
  final String value;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: foreground),
              ),
              Text(
                subtitle,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: foreground),
              ),
            ],
          ),
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: foreground),
          ),
        ],
      ),
    );
  }
}

