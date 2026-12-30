// Purpose: List of the farmer's farms.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/norfield_widgets.dart';

class MyFarmsScreen extends StatelessWidget {
  const MyFarmsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(
        onNotifications: () => notice(context, 'Notifications'),
      ),
      bottomNavigationBar: const FarmerNavBar(index: 1),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('My farms', style: T.headlineLg()),
                    Text(
                      'Manage your registered plots and crop logs.',
                      style: T.body(),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: () => context.push('/farm-form'),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add farm'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          EqualGrid(
            columns: 3,
            children: [
              _summary('Total farms', '2'),
              _summary('Up to date', '1 / 2'),
              _summary('Avg quality', '81.5'),
            ],
          ),
          const SizedBox(height: 20),
          const _FarmCard(
            farmId: 'farm1',
            name: 'Bamenda Highlands Farm',
            subtitle: 'West Region · Roma Tomatoes · 2.4 ha',
            overdue: false,
            stats: {
              'Quality': '84/100',
              'Logs': '1,340',
              'Days': '28',
              'Listings': '3',
            },
            conditions: {'Moisture': '64%', 'Temp': '24°C', 'Humidity': '72%'},
            updated: 'Updated 30 mins ago',
            code: 'Added Jan 2026 · NF-001',
          ),
          const SizedBox(height: 12),
          const _FarmCard(
            farmId: 'farm2',
            name: 'Mbouda Valley Plot',
            subtitle: 'West Region · Sweet Cassava · 1.8 ha',
            overdue: true,
            stats: {
              'Last score': '79/100',
              'Logs': '920',
              'Days': '19',
              'Listings': '1',
            },
            conditions: {'Moisture': '58%', 'Temp': '26°C', 'Humidity': '68%'},
            updated: 'Last log 6 hours ago',
            code: 'Added Feb 2026 · NF-002',
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => context.push('/farm-form'),
            child: CustomPaint(
              painter: _DashedBorder(),
              child: SizedBox(
                height: 72,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_circle_outline, color: C.primary),
                    const SizedBox(width: 8),
                    Text('Add another farm', style: T.labelLg(C.primary)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summary(String title, String value) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: T.small()),
        Text(value, style: T.headlineMd()),
      ],
    ),
  );
}

class _FarmCard extends StatelessWidget {
  const _FarmCard({
    required this.farmId,
    required this.name,
    required this.subtitle,
    required this.overdue,
    required this.stats,
    required this.conditions,
    required this.updated,
    required this.code,
  });

  final String farmId, name, subtitle, updated, code;
  final bool overdue;
  final Map<String, String> stats, conditions;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderColor: overdue ? C.error : C.outline,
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
                    Text(name, style: T.headlineSm()),
                    if (!overdue)
                      const Pill(
                        'Forecast active',
                        bg: C.tertiaryContainer,
                        fg: C.tertiary,
                      ),
                    Text(subtitle, style: T.body()),
                  ],
                ),
              ),
              overdue
                  ? const Pill(
                      'Overdue',
                      bg: C.errorContainer,
                      fg: C.error,
                      dot: C.error,
                    )
                  : const Pill('Active', dot: C.primary),
            ],
          ),
          if (overdue) ...[
            const SizedBox(height: 12),
            AppCard(
              color: C.errorContainer,
              borderColor: C.error,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.warning_amber, size: 20, color: C.error),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'No farm update in 6 hours. Review your farm log to keep scores current.',
                      style: T.body(C.error),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const Divider(height: 24, color: C.container),
          Row(
            children: [
              for (final s in stats.entries)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.key, style: T.small()),
                      Text(s.value, style: T.labelLg()),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          EqualGrid(
            columns: 3,
            gap: 4,
            children: [
              for (final c in conditions.entries)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: C.background,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.key, style: T.small()),
                      Text(c.value, style: T.labelLg()),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            children: [
              Text(updated, style: T.small(overdue ? C.error : C.muted)),
              Text(code, style: T.mono()),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.push('/farm-form', extra: farmId),
                  child: const Text('Edit farm'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: C.primaryContainer,
                    foregroundColor: C.onPrimaryContainer,
                  ),
                  onPressed: () => context.go('/dashboard'),
                  child: const Text('View dashboard'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DashedBorder extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(8),
    );
    canvas.drawRRect(rect, Paint()..color = C.surface);
    final line = Paint()
      ..color = C.outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (final metric in (Path()..addRRect(rect)).computeMetrics()) {
      for (double d = 0; d < metric.length; d += 10) {
        canvas.drawPath(metric.extractPath(d, d + 6), line);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
