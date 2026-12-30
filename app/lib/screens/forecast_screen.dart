// Purpose: Harvest forecast details.
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/norfield_widgets.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: C.surface,
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Norfield', style: T.small()),
            Text('Harvest forecast', style: T.headlineMd()),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => notice(context, 'New listing'),
            child: const Text('Create listing'),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _header(),
          const SizedBox(height: 20),
          EqualGrid(
            children: [
              _metric('Harvest window', 'Jan 1 – Jan 8', '7-day window'),
              _metric(
                'Confidence',
                '88%',
                'High reliability',
                C.onPrimaryContainer,
              ),
              _metric('Buyers alerted', '9', '3 viewed listing', C.buyer),
              _metric('Data points', '56', '28-day cycle'),
            ],
          ),
          const SizedBox(height: 20),
          const SectionHeader('28-day growth trend'),
          _chart(),
          const SizedBox(height: 20),
          const SectionHeader('Confidence breakdown'),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _factor('Moisture trend', 90, C.primary),
                _factor('Temperature trend', 86, C.primary),
                _factor('Data completeness', 88, C.secondary),
                Text(
                  'Overall confidence equals the average of these three factors.',
                  style: T.small(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(
            'Buyers alerted',
            trailing: Text('Identities hidden', style: T.small()),
          ),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _buyer(
                  'Buyer A · Littoral',
                  'Alert: Tomatoes, Quality 70+',
                  const Pill('Pre-order interest'),
                ),
                const Divider(height: 1, color: C.container),
                _buyer(
                  'Buyer B · Centre',
                  'Alert: Vegetables, West',
                  const Pill(
                    'Viewed listing',
                    bg: C.buyerContainer,
                    fg: C.buyer,
                  ),
                ),
                const Divider(height: 1, color: C.container),
                _buyer(
                  'Buyer C · West',
                  'Alert: Tomatoes, Quality 80+',
                  const Pill('No response yet', bg: C.container, fg: C.muted),
                ),
                const Divider(height: 1, color: C.container),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text('+ 6 more buyers notified', style: T.small()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader('Forecast timeline'),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _event(
                  C.primary,
                  'Confidence updated after new logs',
                  'Today · Confidence rose from 84% to 88%',
                ),
                _event(
                  C.buyer,
                  'Matching buyers were notified',
                  '2 days ago · 9 buyers alerted',
                ),
                _event(
                  C.secondary,
                  'Forecast created: 28 days of farm data',
                  '4 days ago · Window Jan 1 – Jan 8',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    Widget chip(String text) =>
        Pill(text, bg: C.surface, fg: C.tertiary, borderColor: C.amberLight);

    return AppCard(
      color: C.tertiaryContainer,
      borderColor: C.amberLight,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bamenda Highlands Farm · West Region',
            style: T.small(C.tertiary),
          ),
          Row(
            children: [
              Expanded(child: Text('Roma Tomatoes', style: T.headlineLg())),
              const Pill('Active'),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: [
              chip('88% confidence'),
              chip('56 farm logs'),
              chip('28 days of data'),
            ],
          ),
          const Divider(height: 24, color: C.amberLight),
          Row(
            children: [
              Expanded(
                child: Text('12 days to harvest', style: T.metric(C.tertiary)),
              ),
              Text('Generated Dec 19', style: T.small(C.tertiary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metric(
    String title,
    String value,
    String sub, [
    Color color = C.onSurface,
  ]) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: T.small()),
        Text(value, style: T.headlineSm(color)),
        Text(sub, style: T.small()),
      ],
    ),
  );

  Widget _chart() {
    Widget legend(Color color, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 8, height: 8, color: color),
        const SizedBox(width: 4),
        Text(text, style: T.small()),
      ],
    );

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recorded logs vs. forecast window', style: T.small()),
          Wrap(
            spacing: 12,
            children: [
              legend(C.primary, 'Recorded'),
              legend(C.amberLight, 'Forecast'),
            ],
          ),
          const SizedBox(height: 8),
          const AspectRatio(
            aspectRatio: 310 / 90,
            child: CustomPaint(painter: _TrendPainter()),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final l in ['Day 1', 'Day 14', 'Day 28', 'Jan 1–8'])
                Text(l, style: T.mono()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _factor(String label, int value, Color color) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: T.label(C.bodyDark))),
            Text('$value%', style: T.mono(C.primary)),
          ],
        ),
        const SizedBox(height: 4),
        ProgressBar(value / 100, color: color, height: 8),
      ],
    ),
  );

  Widget _buyer(String name, String alert, Widget status) => Padding(
    padding: const EdgeInsets.all(12),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: T.label()),
              Text(alert, style: T.small()),
            ],
          ),
        ),
        const SizedBox(width: 8),
        status,
      ],
    ),
  );

  Widget _event(Color color, String title, String sub) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        Icon(Icons.circle, size: 8, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: T.label()),
              Text(sub, style: T.small()),
            ],
          ),
        ),
      ],
    ),
  );
}

class _TrendPainter extends CustomPainter {
  const _TrendPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // Bar tops in the original 310 x 90 SVG; all bars end at y = 84.
    const tops = [54, 50, 46, 42, 38, 34, 30, 26, 24, 22, 18, 16, 14, 18, 22];
    canvas.scale(size.width / 310, size.height / 90);
    for (var i = 0; i < tops.length; i++) {
      final bar = RRect.fromLTRBR(
        6.0 + i * 20,
        tops[i].toDouble(),
        20.0 + i * 20,
        84,
        const Radius.circular(2),
      );
      final forecast = i >= 10;
      canvas.drawRRect(
        bar,
        Paint()..color = forecast ? C.tertiaryContainer : C.primary,
      );
      if (forecast) {
        final line = Paint()
          ..color = C.tertiary
          ..style = PaintingStyle.stroke;
        for (final m in (Path()..addRRect(bar)).computeMetrics()) {
          for (double d = 0; d < m.length; d += 5) {
            canvas.drawPath(m.extractPath(d, d + 3), line);
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
