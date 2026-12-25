// Purpose: Add or edit a farm.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/norfield_theme.dart';
import '../widgets/norfield_widgets.dart';

/// Pass a farm id ('farm1' or 'farm2') to open in edit mode.
class FarmFormScreen extends StatefulWidget {
  const FarmFormScreen({super.key, this.farmId});

  final String? farmId;

  @override
  State<FarmFormScreen> createState() => _FarmFormScreenState();
}

class _FarmFormScreenState extends State<FarmFormScreen> {
  final _name = TextEditingController();
  final _town = TextEditingController();
  final _size = TextEditingController();
  final _lat = TextEditingController();
  final _lng = TextEditingController();
  final _notes = TextEditingController();

  String _region = 'West';
  String _crop = 'Roma Tomatoes';
  String _soil = 'Volcanic loam';
  String _irrigation = 'Rain-fed';
  String _cadence = 'Daily';
  DateTime _planted = DateTime(2026, 10, 15);

  int _step = 1;
  bool _edit = false;
  bool _baseline = false;
  bool _saved = false;
  bool _archived = false;

  @override
  void initState() {
    super.initState();
    final id = widget.farmId;
    if (id != null) _loadFarm(id);
  }

  void _loadFarm(String id) {
    final second = id == 'farm2';
    _edit = true;
    _name.text = second ? 'Mbouda Valley Plot' : 'Bamenda Highlands Farm';
    _town.text = second ? 'Mbouda' : 'Bafoussam';
    _size.text = second ? '1.8' : '2.4';
    _crop = second ? 'Sweet Cassava' : 'Roma Tomatoes';
  }

  @override
  void dispose() {
    for (final c in [_name, _town, _size, _lat, _lng, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _planted,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) setState(() => _planted = date);
  }

  String _or(TextEditingController c, String fallback) =>
      c.text.trim().isEmpty ? fallback : c.text.trim();

  @override
  Widget build(BuildContext context) {
    const stepNames = ['Farm details', 'Crop & log setup', 'Confirm'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: C.surface,
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Norfield', style: T.small()),
            Text(_edit ? 'Edit farm' : 'Add farm', style: T.headlineMd()),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => setState(() {
              if (_edit) {
                _edit = false;
              } else {
                _loadFarm('farm1');
              }
            }),
            child: Text(_edit ? 'Add mode' : 'Edit mode'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Expanded(
                child: Text('Step $_step of 3 — ${stepNames[_step - 1]}',
                    style: T.label(C.onPrimaryContainer)),
              ),
              Pill(_edit ? 'Editing farm' : 'New farm'),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              for (var i = 1; i <= 3; i++) ...[
                if (i > 1) const SizedBox(width: 4),
                Expanded(
                    child: ProgressBar(i <= _step ? 1 : 0, height: 8)),
              ],
            ]),
            const SizedBox(height: 20),
            if (_step == 1) ..._details(),
            if (_step == 2) ..._setup(),
            if (_step == 3) ..._confirm(),
            if (_edit) ...[const SizedBox(height: 20), _archive()],
          ],
        ),
      ),
    );
  }

  Widget _labelled(String label, Widget field) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: T.label(C.bodyDark)),
            const SizedBox(height: 4),
            field,
          ],
        ),
      );

  Widget _input(TextEditingController c, String hint,
          {TextInputType? type, int lines = 1}) =>
      TextField(
        controller: c,
        keyboardType: type,
        maxLines: lines,
        decoration: InputDecoration(hintText: hint),
      );

  Widget _dropdown(String value, List<String> options,
          ValueChanged<String> onChanged) =>
      InputDecorator(
        decoration: const InputDecoration(),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            isDense: true,
            items: [
              for (final o in options)
                DropdownMenuItem(
                    value: o,
                    child: Text(o, overflow: TextOverflow.ellipsis)),
            ],
            onChanged: (v) => setState(() => onChanged(v!)),
          ),
        ),
      );

  List<Widget> _details() => [
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _labelled('Farm name',
                  _input(_name, 'e.g. Bamenda Highlands Farm')),
              Row(children: [
                Expanded(
                  child: _labelled(
                    'Region',
                    _dropdown(_region, const [
                      'West', 'Centre', 'Littoral', 'North-West', 'South-West',
                      'South', 'East', 'Adamawa', 'North', 'Far North',
                    ], (v) => _region = v),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _labelled(
                      'Town / village', _input(_town, 'e.g. Bafoussam')),
                ),
              ]),
              Row(children: [
                Expanded(
                  child: _labelled(
                    'Size (hectares)',
                    _input(_size, '2.4',
                        type: const TextInputType.numberWithOptions(
                            decimal: true)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _labelled(
                    'Primary crop',
                    _dropdown(_crop, const [
                      'Roma Tomatoes', 'Sweet Cassava', 'Plantain', 'Maize',
                      'Irish Potatoes',
                    ], (v) => _crop = v),
                  ),
                ),
              ]),
              _labelled(
                'Planting date',
                InkWell(
                  onTap: _pickDate,
                  child: InputDecorator(
                    decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.calendar_today, size: 18)),
                    child: Text(MaterialLocalizations.of(context)
                        .formatMediumDate(_planted)),
                  ),
                ),
              ),
              _labelled(
                'Coordinates (optional)',
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextButton.icon(
                      // Demo values. Use the geolocator package for real GPS.
                      onPressed: () {
                        _lat.text = '5.9631';
                        _lng.text = '10.1591';
                      },
                      icon: const Icon(Icons.my_location, size: 18),
                      label: const Text('Use my phone location'),
                    ),
                    Row(children: [
                      Expanded(child: _input(_lat, 'Latitude')),
                      const SizedBox(width: 8),
                      Expanded(child: _input(_lng, 'Longitude')),
                    ]),
                    Text('Used for regional harvest reports.',
                        style: T.small()),
                  ],
                ),
              ),
              _labelled(
                  'Additional notes (optional)',
                  _input(_notes, 'Terraced hillside plot near stream...',
                      lines: 2)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => setState(() => _step = 2),
          child: const Text('Continue to crop setup →'),
        ),
      ];

  List<Widget> _setup() => [
        AppCard(
          color: C.secondaryContainer,
          borderColor: C.secondary,
          child: Text(
              'Set your baseline growing conditions so Norfield can calculate quality scores and 28-day harvest windows.',
              style: T.body(C.onSecondaryContainer)),
        ),
        const SizedBox(height: 16),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _labelled(
                  'Soil type',
                  _dropdown(
                      _soil,
                      const ['Volcanic loam', 'Clay loam', 'Sandy loam'],
                      (v) => _soil = v)),
              _labelled(
                  'Irrigation method',
                  _dropdown(
                      _irrigation,
                      const ['Rain-fed', 'Stream-fed', 'Drip / manual'],
                      (v) => _irrigation = v)),
              _labelled(
                  'Check-in reminder',
                  _dropdown(
                      _cadence,
                      const ['Daily', 'Every 3 days', 'Weekly'],
                      (v) => _cadence = v)),
              OutlinedButton.icon(
                onPressed: () => setState(() => _baseline = true),
                icon: const Icon(Icons.fact_check_outlined, size: 18),
                label: const Text('Confirm crop baseline'),
              ),
              if (_baseline) ...[
                const SizedBox(height: 8),
                AppCard(
                  color: C.primaryContainer,
                  borderColor: C.primary,
                  child: Text('✓ Baseline confirmed. Ready to save your farm.',
                      style: T.body(C.onPrimaryContainer)),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => setState(() => _step = 1),
              child: const Text('Back'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FilledButton(
              onPressed: () => setState(() => _step = 3),
              child: const Text('Review farm'),
            ),
          ),
        ]),
      ];

  Widget _summaryRow(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(children: [
          Text(label, style: T.label(C.muted)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(value,
                textAlign: TextAlign.end, style: T.body(C.onSurface)),
          ),
        ]),
      );

  List<Widget> _confirm() => [
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            _summaryRow('Farm name', _or(_name, 'Bamenda Highlands Farm')),
            _summaryRow('Location', '${_or(_town, 'Bafoussam')}, $_region'),
            _summaryRow('Crop & size', '$_crop · ${_or(_size, '2.4')} ha'),
            _summaryRow('Soil & irrigation', '$_soil · $_irrigation'),
          ]),
        ),
        const SizedBox(height: 16),
        if (_saved) ...[
          AppCard(
            color: C.primaryContainer,
            borderColor: C.primary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    'Farm saved! You can now log conditions or create a produce listing.',
                    style: T.body(C.onPrimaryContainer)),
                Wrap(children: [
                  TextButton(
                    onPressed: () =>
                        context.go('/farms'),
                    child: const Text('Go to My Farms'),
                  ),
                  TextButton(
                    onPressed: () =>
                        context.go('/dashboard'),
                    child: const Text('Open Dashboard'),
                  ),
                ]),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
        Row(children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () =>
                  context.go('/farms'),
              child: const Text('Cancel'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FilledButton(
              onPressed: () => setState(() => _saved = true),
              child: const Text('Save farm'),
            ),
          ),
        ]),
      ];

  Widget _archive() => AppCard(
        color: C.errorContainer,
        borderColor: C.error,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Archive this farm', style: T.headlineSm(C.error)),
            const SizedBox(height: 8),
            Text(
                'Archiving hides this farm from active listings. Your past sales and trust score history are kept.',
                style: T.body(C.error)),
            const SizedBox(height: 8),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: C.error),
              onPressed: () => setState(() => _archived = true),
              child: const Text('Archive farm'),
            ),
            if (_archived)
              TextButton(
                onPressed: () =>
                    context.go('/farms'),
                child: const Text('Farm archived. Return to My Farms'),
              ),
          ],
        ),
      );
}
