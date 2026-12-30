// Purpose: Farmer dashboard.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/norfield_widgets.dart';

class FarmData {
  const FarmData({
    required this.name,
    required this.status,
    required this.quality,
    required this.listings,
    required this.listingsSub,
    required this.harvest,
    required this.moisture,
    required this.temp,
    required this.tempBar,
    required this.humidity,
    required this.light,
    required this.rain,
    required this.crop,
    required this.confidence,
    required this.buyers,
  });

  final String name, status, listingsSub, harvest, rain, crop;
  final int quality, listings, moisture, temp, tempBar, humidity, light;
  final int confidence, buyers;
}

const farms = [
  FarmData(
    name: 'Bamenda Highlands Farm — West Region',
    status: 'Last farm check: 30 mins ago · Farm active',
    quality: 84,
    listings: 3,
    listingsSub: '2 with forecast',
    harvest: '12 days',
    moisture: 64,
    temp: 24,
    tempBar: 72,
    humidity: 72,
    light: 78,
    rain: 'Dry · Good field access',
    crop: 'Roma Tomatoes · Jan 1 – Jan 8',
    confidence: 88,
    buyers: 9,
  ),
  FarmData(
    name: 'Mbouda Valley Plot — West Region',
    status: 'Last farm check: 1 hour ago · Farm active',
    quality: 79,
    listings: 1,
    listingsSub: '1 with forecast',
    harvest: '19 days',
    moisture: 58,
    temp: 26,
    tempBar: 76,
    humidity: 68,
    light: 82,
    rain: 'Light mist · Soil moist',
    crop: 'Sweet Cassava · Jan 8 – Jan 15',
    confidence: 81,
    buyers: 5,
  ),
];

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _farm = 0;
  final _unread = {0, 1, 2};
  final _alertsKey = GlobalKey();

  FarmData get d => farms[_farm];

  void _scrollToAlerts() => Scrollable.ensureVisible(
    _alertsKey.currentContext!,
    duration: const Duration(milliseconds: 300),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(onNotifications: _scrollToAlerts),
      bottomNavigationBar: const FarmerNavBar(index: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _greeting(),
            const SizedBox(height: 20),
            _metrics(),
            const SizedBox(height: 20),
            _conditions(),
            const SizedBox(height: 20),
            _breakdown(),
            const SizedBox(height: 20),
            _forecast(),
            const SizedBox(height: 20),
            _alerts(),
            const SizedBox(height: 20),
            _listings(),
          ],
        ),
      ),
    );
  }

  Widget _greeting() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Good afternoon, Jean', style: T.headlineLg()),
                const SizedBox(height: 4),
                Text('● ${d.status}', style: T.small()),
              ],
            ),
          ),
          OutlinedButton.icon(
            onPressed: () => context.push('/farm-form'),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add farm'),
          ),
        ],
      ),
      const SizedBox(height: 12),
      InputDecorator(
        decoration: const InputDecoration(labelText: 'Active farm'),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: _farm,
            isExpanded: true,
            isDense: true,
            items: [
              for (var i = 0; i < farms.length; i++)
                DropdownMenuItem(
                  value: i,
                  child: Text(farms[i].name, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (v) => setState(() => _farm = v!),
          ),
        ),
      ),
    ],
  );

  Widget _metric(
    String title,
    IconData icon,
    Color iconColor,
    String value,
    String sub,
  ) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: T.small())),
            Icon(icon, size: 18, color: iconColor),
          ],
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(value, style: T.metric()),
        ),
        const SizedBox(height: 4),
        Text(sub, style: T.small()),
      ],
    ),
  );

  Widget _metrics() => EqualGrid(
    children: [
      _metric(
        'Quality score',
        Icons.verified_outlined,
        C.primary,
        '${d.quality} / 100',
        'Verified',
      ),
      _metric(
        'Trust score',
        Icons.verified_user_outlined,
        C.buyer,
        '4.72 / 5.0',
        '14 completed sales',
      ),
      _metric(
        'Active listings',
        Icons.inventory_2_outlined,
        C.secondary,
        '${d.listings}',
        d.listingsSub,
      ),
      _metric(
        'Harvest forecast',
        Icons.event_available_outlined,
        C.tertiary,
        d.harvest,
        'Est. ready',
      ),
    ],
  );

  Widget _condition(
    String title,
    String rating,
    String value,
    double bar,
    Color color,
  ) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: T.small())),
            Text(
              rating,
              style: T.small(rating == 'Fair' ? C.tertiary : C.primary),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(value, style: T.headlineSm()),
        const SizedBox(height: 4),
        ProgressBar(bar, color: color),
      ],
    ),
  );

  Widget _conditions() => Column(
    children: [
      SectionHeader(
        'Farm conditions',
        trailing: Text('Updated every 30 min', style: T.small()),
      ),
      EqualGrid(
        children: [
          _condition(
            'Soil moisture',
            'Good',
            '${d.moisture}%',
            d.moisture / 100,
            C.primary,
          ),
          _condition(
            'Temperature',
            'Good',
            '${d.temp}°C',
            d.tempBar / 100,
            C.primary,
          ),
          _condition(
            'Humidity',
            'Good',
            '${d.humidity}%',
            d.humidity / 100,
            C.secondary,
          ),
          _condition(
            'Sunlight',
            'Fair',
            '${d.light}%',
            d.light / 100,
            C.tertiary,
          ),
        ],
      ),
      const SizedBox(height: 8),
      AppCard(
        child: Row(
          children: [
            _iconBox(
              Icons.wb_sunny_outlined,
              C.secondaryContainer,
              C.onSecondaryContainer,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Rainfall status', style: T.label()),
                  Text(d.rain, style: T.body()),
                ],
              ),
            ),
            const Pill(
              'Clear',
              bg: C.secondaryContainer,
              fg: C.onSecondaryContainer,
            ),
          ],
        ),
      ),
    ],
  );

  Widget _iconBox(IconData icon, Color bg, Color fg) => Container(
    width: 36,
    height: 36,
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Icon(icon, size: 20, color: fg),
  );

  Widget _breakdown() => Column(
    children: [
      const SectionHeader('Quality score breakdown'),
      AppCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: C.primaryContainer,
                    border: Border.all(color: C.primary, width: 2),
                  ),
                  child: Text(
                    '${d.quality}',
                    style: T.headlineMd(C.onPrimaryContainer),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Overall crop quality', style: T.headlineSm()),
                      Text('7-day steady upward trend', style: T.body()),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24, color: C.container),
            EqualGrid(
              children: [
                for (final name in ['Moisture', 'Temp', 'Humidity', 'Sunlight'])
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: C.background,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(name, style: T.label(C.bodyDark))),
                        name == 'Sunlight'
                            ? const Pill(
                                'Fair',
                                bg: C.tertiaryContainer,
                                fg: C.tertiary,
                              )
                            : const Pill('Good'),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: Text('7-day score trend', style: T.small())),
                Text('78 → 84', style: T.mono(C.primary)),
              ],
            ),
            const SizedBox(
              height: 56,
              width: double.infinity,
              child: CustomPaint(painter: _SparklinePainter()),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _forecast() => Column(
    children: [
      SectionHeader(
        'Harvest forecast',
        trailing: TextButton(
          onPressed: () => context.push('/forecast'),
          child: const Text('View full'),
        ),
      ),
      AppCard(
        color: C.tertiaryContainer,
        borderColor: C.amberLight,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('28-day crop window', style: T.small(C.tertiary)),
                      Text(d.crop, style: T.headlineSm()),
                    ],
                  ),
                ),
                Pill(
                  '${d.confidence}% conf.',
                  bg: C.surface,
                  fg: C.tertiary,
                  borderColor: C.amberLight,
                ),
              ],
            ),
            const Divider(height: 24, color: C.amberLight),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${d.buyers} buyers alerted for this window',
                    style: T.body(C.tertiary),
                  ),
                ),
                OutlinedButton(
                  onPressed: () => context.push('/forecast'),
                  child: const Text('Details'),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );

  Widget _alert(
    int i,
    IconData icon,
    Color bg,
    Color fg,
    String title,
    String body,
    String time,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: GestureDetector(
      onTap: () => setState(() => _unread.remove(i)),
      child: AppCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _iconBox(icon, bg, fg),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(title, style: T.label())),
                      if (_unread.contains(i))
                        const Icon(Icons.circle, size: 8, color: C.primary),
                    ],
                  ),
                  Text(body, style: T.body(C.bodyDark)),
                  Text(time, style: T.small()),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _alerts() => Column(
    key: _alertsKey,
    children: [
      SectionHeader(
        'Recent alerts',
        trailing: TextButton(
          onPressed: () => notice(context, 'Notifications'),
          child: const Text('View all'),
        ),
      ),
      _alert(
        0,
        Icons.chat_bubble_outline,
        C.buyerContainer,
        C.buyer,
        'New buyer inquiry',
        'Douala Fresh Market asked about 120 kg of Roma Tomatoes.',
        '18 mins ago',
      ),
      _alert(
        1,
        Icons.event_available_outlined,
        C.tertiaryContainer,
        C.tertiary,
        'Harvest window updated',
        '9 buyers were notified for your Jan 1 – Jan 8 harvest window.',
        '2 hours ago',
      ),
      _alert(
        2,
        Icons.star_outline,
        C.primaryContainer,
        C.onPrimaryContainer,
        'Trust score increased',
        'Completed delivery to Yaoundé Central Co-op raised your score to 4.72.',
        'Yesterday',
      ),
    ],
  );

  Widget _listing(String name, String detail, int quality) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: AppCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(name, style: T.headlineSm()),
                    const Pill('Active'),
                  ],
                ),
                Text(detail, style: T.body()),
                Text(
                  'Quality $quality/100 · Forecast linked',
                  style: T.small(C.onPrimaryContainer),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () => notice(context, 'Edit listing'),
            child: const Text('Edit'),
          ),
        ],
      ),
    ),
  );

  Widget _listings() => Column(
    children: [
      SectionHeader(
        'My active listings',
        trailing: TextButton(
          onPressed: () => notice(context, 'My Listings'),
          child: const Text('View all'),
        ),
      ),
      _listing('Roma Tomatoes', '200 kg remaining · 450 XAF/kg', 84),
      _listing('Sweet Cassava', '350 kg remaining · 280 XAF/kg', 81),
      SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          onPressed: () => notice(context, 'New listing'),
          icon: const Icon(Icons.add_circle_outline),
          label: const Text('Create new listing'),
        ),
      ),
    ],
  );
}

class _SparklinePainter extends CustomPainter {
  const _SparklinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    const points = [
      Offset(8, 42),
      Offset(56, 38),
      Offset(104, 35),
      Offset(152, 30),
      Offset(200, 26),
      Offset(248, 20),
      Offset(292, 14),
    ];
    final scaled = [
      for (final p in points)
        Offset(p.dx * size.width / 300, p.dy * size.height / 56),
    ];
    final path = Path()..moveTo(scaled.first.dx, scaled.first.dy);
    for (final p in scaled.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = C.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawCircle(scaled.last, 4, Paint()..color = C.primary);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
