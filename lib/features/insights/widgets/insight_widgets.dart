import 'package:fl_chart/fl_chart.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/constants.dart';
import '../../../core/theme.dart';
import '../weekly_insights.dart';

/// Card with a title row, used for every section on the Insights screen.
class InsightCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;
  const InsightCard({super.key, required this.title, this.subtitle, this.trailing, required this.child});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          LayoutBuilder(builder: (context, c) => Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Semantics(header: true, child: Text(title, style: t.titleMedium)),
              if (subtitle != null) Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(subtitle!, style: t.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              ),
            ])),
            // Capped so a long pill wraps instead of overflowing at large text sizes.
            if (trailing != null) ...[
              const SizedBox(width: 8),
              ConstrainedBox(constraints: BoxConstraints(maxWidth: c.maxWidth * 0.55), child: trailing!),
            ],
          ])),
          const SizedBox(height: 16),
          child,
        ]),
      ),
    );
  }
}

class Pill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color background;
  final Color foreground;
  /// What a screen reader says instead of [label], e.g. "Up 0.3 from last week".
  final String? semanticLabel;
  const Pill({
    super.key, required this.label, this.icon, required this.background, required this.foreground,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(999)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      if (icon != null) ...[Icon(icon, size: 14, color: foreground), const SizedBox(width: 4)],
      Flexible(child: Text(label, semanticsLabel: semanticLabel,
        style: TextStyle(color: foreground, fontSize: 12, fontWeight: FontWeight.w700))),
    ]),
  );
}

/// Change chip for a metric. [lowerIsBetter] flips the colors (pain).
class DeltaChip extends StatelessWidget {
  final double? change;
  final bool lowerIsBetter;
  final String unit;
  const DeltaChip({super.key, required this.change, this.lowerIsBetter = false, this.unit = ''});

  @override
  Widget build(BuildContext context) {
    final c = change;
    if (c == null || c.abs() < 0.05) {
      return const Pill(label: 'no change', background: AppColors.neutralSoft, foreground: AppColors.neutralText,
        semanticLabel: 'No change from last week');
    }
    final good = lowerIsBetter ? c < 0 : c > 0;
    final amount = '${c.abs().toStringAsFixed(1)}$unit';
    return Pill(
      label: '${c > 0 ? '+' : '−'}$amount',
      semanticLabel: '${c > 0 ? 'Up' : 'Down'} $amount from last week',
      icon: c > 0 ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
      background: good ? AppColors.goodSoft : AppColors.badSoft,
      foreground: good ? AppColors.good : AppColors.bad,
    );
  }
}

class MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final String? unit;
  final IconData icon;
  final Color color;
  final Color softColor;
  final Widget footer;
  const MetricTile({
    super.key, required this.label, required this.value, this.unit, required this.icon,
    required this.color, required this.softColor, required this.footer,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    // One focus stop for the whole tile ("Avg pain, 3.2, /10, Down 0.4 from
    // last week"). Sized by its content rather than a fixed height so it
    // grows with large text instead of overflowing.
    return MergeSemantics(child: Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(color: softColor, borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: t.labelLarge?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant))),
          ]),
          const SizedBox(height: 12),
          Wrap(crossAxisAlignment: WrapCrossAlignment.end, children: [
            Text(value, style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -1)),
            if (unit != null) Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(unit!, style: t.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
            ),
          ]),
          const SizedBox(height: 12),
          ConstrainedBox(constraints: const BoxConstraints(minHeight: 26),
            child: Align(alignment: Alignment.centerLeft, child: footer)),
        ]),
      ),
    ));
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  final bool dashed;
  const _LegendDot({required this.color, required this.label, this.dashed = false});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 14, height: dashed ? 3 : 10,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
    const SizedBox(width: 6),
    Flexible(child: Text(label, style: Theme.of(context).textTheme.bodySmall)),
  ]);
}

/// 14-day pain line with sleep hours drawn on the same 0–10 scale.
class PainSleepChart extends StatelessWidget {
  final List<DaySummary> days;
  const PainSleepChart({super.key, required this.days});

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final painSpots = [
      for (int i = 0; i < days.length; i++) if (days[i].pain != null) FlSpot(i.toDouble(), days[i].pain!),
    ];
    final sleepSpots = [
      for (int i = 0; i < days.length; i++) if (days[i].sleepHours != null) FlSpot(i.toDouble(), days[i].sleepHours!),
    ];
    final labelStyle = TextStyle(fontSize: 11, color: muted);
    final chart = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Wrap(spacing: 16, children: [
        _LegendDot(color: AppColors.pain, label: 'Pain (0–10)'),
        _LegendDot(color: AppColors.sleep, label: 'Sleep (hours)', dashed: true),
      ]),
      const SizedBox(height: 12),
      SizedBox(
        height: 210,
        child: LineChart(LineChartData(
          minX: 0, maxX: (days.length - 1).toDouble(), minY: 0, maxY: 10,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            drawVerticalLine: false, horizontalInterval: 2.5,
            getDrawingHorizontalLine: (_) => const FlLine(color: AppColors.outline, strokeWidth: 1),
          ),
          rangeAnnotations: RangeAnnotations(verticalRangeAnnotations: [
            VerticalRangeAnnotation(x1: 6.5, x2: (days.length - 1).toDouble(),
              color: AppColors.seed.withValues(alpha: 0.05)),
          ]),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(), rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(sideTitles: SideTitles(
              showTitles: true, reservedSize: 28, interval: 5,
              getTitlesWidget: (v, _) => Text(v.toInt().toString(), style: labelStyle),
            )),
            bottomTitles: AxisTitles(sideTitles: SideTitles(
              showTitles: true, reservedSize: 24, interval: 1,
              getTitlesWidget: (v, _) {
                final i = v.toInt();
                if (i < 0 || i >= days.length || (days.length - 1 - i) % 2 != 0) return const SizedBox.shrink();
                return Padding(padding: const EdgeInsets.only(top: 6),
                  child: Text(DateFormat.E().format(days[i].day).substring(0, 2), style: labelStyle));
              },
            )),
          ),
          lineTouchData: const LineTouchData(enabled: false),
          lineBarsData: [
            LineChartBarData(
              spots: sleepSpots, isCurved: true, curveSmoothness: 0.25, color: AppColors.sleep,
              barWidth: 2, dashArray: const [6, 4], dotData: const FlDotData(show: false),
            ),
            LineChartBarData(
              spots: painSpots, isCurved: true, curveSmoothness: 0.25, color: AppColors.pain, barWidth: 3,
              dotData: FlDotData(getDotPainter: (s, __, ___, ____) => FlDotCirclePainter(
                radius: 3, color: Colors.white, strokeColor: AppColors.pain, strokeWidth: 2)),
              belowBarData: BarAreaData(show: true, gradient: LinearGradient(
                begin: Alignment.topCenter, end: Alignment.bottomCenter,
                colors: [AppColors.pain.withValues(alpha: 0.22), AppColors.pain.withValues(alpha: 0.0)],
              )),
            ),
          ],
        )),
      ),
      const SizedBox(height: 6),
      Text('Shaded area is this week.', style: TextStyle(fontSize: 11, color: muted)),
    ]);
    return Semantics(container: true, label: describePainSleepChart(days), child: ExcludeSemantics(child: chart));
  }
}

String _avgOf(Iterable<double?> v, String unit) {
  final xs = v.whereType<double>().toList();
  return xs.isEmpty ? 'not logged' : '${(xs.reduce((a, b) => a + b) / xs.length).toStringAsFixed(1)} $unit';
}

/// Screen-reader text for [PainSleepChart]: the averages a sighted user reads
/// off the two halves of the chart.
String describePainSleepChart(List<DaySummary> days) {
  final split = days.length > 7 ? days.length - 7 : 0;
  final last = days.sublist(split), prior = days.sublist(0, split);
  final painDays = days.where((d) => d.pain != null).length;
  String week(List<DaySummary> w) =>
      'average pain ${_avgOf(w.map((d) => d.pain), 'out of 10')}, '
      'average sleep ${_avgOf(w.map((d) => d.sleepHours), 'hours')}.';
  final buf = StringBuffer('Chart of pain and sleep over the last ${days.length} days, '
      'pain logged on $painDays of them. This week: ${week(last)}');
  if (prior.isNotEmpty) buf.write(' Week before: ${week(prior)}');
  return buf.toString();
}

/// Least-squares slope of pain against hours slept, or null when undefined.
double? sleepPainSlope(List<(double, double)> points) {
  if (points.length < 2) return null;
  final n = points.length;
  final mx = points.map((p) => p.$1).reduce((a, b) => a + b) / n;
  final my = points.map((p) => p.$2).reduce((a, b) => a + b) / n;
  double sxy = 0, sxx = 0;
  for (final p in points) { sxy += (p.$1 - mx) * (p.$2 - my); sxx += (p.$1 - mx) * (p.$1 - mx); }
  return sxx == 0 ? null : sxy / sxx;
}

/// Screen-reader text for [SleepPainScatter].
String describeSleepPainScatter(List<(double, double)> points) {
  final base = 'Scatter plot of hours slept against same-day pain, ${points.length} days.';
  final slope = sleepPainSlope(points);
  // No spread in hours slept means no evidence either way, not a flat trend.
  if (slope == null) return '$base The trend can\'t be calculated: every day has the same hours of sleep.';
  if (slope.abs() < 0.05) return '$base The trend line is flat.';
  return '$base The trend line shows pain about ${slope.abs().toStringAsFixed(1)} points '
      '${slope < 0 ? 'lower' : 'higher'} for each extra hour of sleep.';
}

/// Scatter plot of sleep hours against same-day pain, with a fitted trend line.
class SleepPainScatter extends StatelessWidget {
  final List<(double, double)> points;
  const SleepPainScatter({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final labelStyle = TextStyle(fontSize: 11, color: muted);
    final xs = points.map((p) => p.$1).toList();
    final minX = (xs.reduce((a, b) => a < b ? a : b) - 0.5).floorToDouble();
    final maxX = (xs.reduce((a, b) => a > b ? a : b) + 0.5).ceilToDouble();
    // Least-squares fit for the trend line.
    final n = points.length;
    final mx = xs.reduce((a, b) => a + b) / n;
    final my = points.map((p) => p.$2).reduce((a, b) => a + b) / n;
    final slope = sleepPainSlope(points) ?? 0.0;
    double fit(double x) => (my + slope * (x - mx)).clamp(0, 10).toDouble();
    // Both layers share axis titles so their plot areas line up exactly.
    FlTitlesData titles(TextStyle style) => FlTitlesData(
      topTitles: const AxisTitles(), rightTitles: const AxisTitles(),
      leftTitles: AxisTitles(
        axisNameWidget: Text('Pain', style: style), axisNameSize: 16,
        sideTitles: SideTitles(showTitles: true, reservedSize: 24, interval: 5,
          getTitlesWidget: (v, _) => Text(v.toInt().toString(), style: style)),
      ),
      bottomTitles: AxisTitles(
        axisNameWidget: Text('Hours slept', style: style), axisNameSize: 18,
        sideTitles: SideTitles(showTitles: true, reservedSize: 22, interval: 1,
          getTitlesWidget: (v, _) => Text('${v.toInt()}h', style: style)),
      ),
    );

    return Semantics(container: true, label: describeSleepPainScatter(points), child: ExcludeSemantics(child: SizedBox(
      height: 220,
      child: Stack(children: [
        LineChart(LineChartData(
          minX: minX, maxX: maxX, minY: 0, maxY: 10,
          borderData: FlBorderData(show: false),
          gridData: const FlGridData(show: false),
          titlesData: titles(labelStyle.copyWith(color: Colors.transparent)),
          lineTouchData: const LineTouchData(enabled: false),
          lineBarsData: [LineChartBarData(
            spots: [FlSpot(minX, fit(minX)), FlSpot(maxX, fit(maxX))],
            color: AppColors.sleep.withValues(alpha: 0.5), barWidth: 2, dashArray: const [4, 4],
            dotData: const FlDotData(show: false),
          )],
        ), duration: Duration.zero),
        ScatterChart(ScatterChartData(
          minX: minX, maxX: maxX, minY: 0, maxY: 10,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            horizontalInterval: 2.5, verticalInterval: 1,
            getDrawingHorizontalLine: (_) => const FlLine(color: AppColors.outline, strokeWidth: 1),
            getDrawingVerticalLine: (_) => const FlLine(color: AppColors.outline, strokeWidth: 1),
          ),
          scatterTouchData: ScatterTouchData(enabled: false),
          titlesData: titles(labelStyle),
          scatterSpots: [
            for (final p in points) ScatterSpot(p.$1, p.$2, dotPainter: FlDotCirclePainter(
              radius: 6, color: AppColors.pain.withValues(alpha: 0.75), strokeColor: Colors.white, strokeWidth: 1.5)),
          ],
        )),
      ]),
    )));
  }
}

/// -1 (less pain), 0 (no difference at one decimal) or 1 (more pain). Decided
/// on the rounded value so the sign, color and label always agree.
int _impactDirection(double d) {
  final rounded = double.parse(d.toStringAsFixed(1));
  return rounded == 0 ? 0 : rounded.sign.toInt();
}

Color _impactColor(BuildContext context, int dir) => switch (dir) {
      > 0 => AppColors.bad,
      < 0 => AppColors.good,
      _ => Theme.of(context).colorScheme.onSurfaceVariant,
    };

/// Signed one-decimal label for a pain difference: "+0.6", "−0.2", or a
/// neutral "0.0" when it rounds to zero (never "−0.0").
String formatImpact(double d) => switch (_impactDirection(d)) {
      > 0 => '+${d.abs().toStringAsFixed(1)}',
      < 0 => '−${d.abs().toStringAsFixed(1)}',
      _ => '0.0',
    };

/// Screen-reader text for one row of [ActivityImpactList].
String describeActivityImpact(ActivityImpact i) {
  final who = '${activityTypeLabels[i.type]}, ${i.daysWith} days';
  return switch (_impactDirection(i.painDifference)) {
    > 0 => '$who: pain ${i.painDifference.abs().toStringAsFixed(1)} points above your trend',
    < 0 => '$who: pain ${i.painDifference.abs().toStringAsFixed(1)} points below your trend',
    _ => '$who: no difference from your trend',
  };
}

/// Diverging bars: how much higher or lower pain was on days with each activity.
class ActivityImpactList extends StatelessWidget {
  final List<ActivityImpact> impacts;
  const ActivityImpactList({super.key, required this.impacts});

  @override
  Widget build(BuildContext context) {
    if (impacts.isEmpty) {
      return Text('Log a few activities to see what helps and what hurts.',
        style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant));
    }
    final maxAbs = impacts.map((i) => i.painDifference.abs()).reduce((a, b) => a > b ? a : b).clamp(0.5, 10.0);
    final t = Theme.of(context).textTheme;
    return Column(children: [
      for (final i in impacts) Semantics(
        container: true,
        label: describeActivityImpact(i),
        excludeSemantics: true,
        child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(children: [
          SizedBox(width: 120, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(activityTypeLabels[i.type]!, style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis),
            Text('${i.daysWith} days', style: t.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          ])),
          Expanded(child: LayoutBuilder(builder: (context, c) {
            final half = c.maxWidth / 2;
            final w = (i.painDifference.abs() / maxAbs) * (half - 4);
            final dir = _impactDirection(i.painDifference);
            final color = _impactColor(context, dir);
            // A neutral reading gets a small centered tick instead of a bar
            // that would imply it leans one way.
            final left = switch (dir) { > 0 => half + 1, < 0 => half - 1 - w, _ => half - 1.5 };
            return SizedBox(height: 22, child: Stack(children: [
              Positioned(left: half - 0.5, top: 0, bottom: 0, child: Container(width: 1, color: AppColors.outline)),
              Positioned(
                left: left, top: 3, bottom: 3,
                child: Container(width: dir == 0 ? 3 : w.clamp(3, half), decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(6))),
              ),
            ]));
          })),
          ConstrainedBox(constraints: const BoxConstraints(minWidth: 52), child: Text(
            formatImpact(i.painDifference),
            textAlign: TextAlign.right,
            style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700,
              color: _impactColor(context, _impactDirection(i.painDifference))),
          )),
        ]),
      )),
      const SizedBox(height: 6),
      Row(children: [
        const SizedBox(width: 120),
        Expanded(child: Row(children: [
          const Icon(Icons.arrow_left_rounded, size: 18, color: AppColors.good),
          Flexible(child: Text('less pain', overflow: TextOverflow.ellipsis,
            style: t.bodySmall?.copyWith(color: AppColors.good))),
          const Spacer(),
          Flexible(child: Text('more pain', overflow: TextOverflow.ellipsis,
            style: t.bodySmall?.copyWith(color: AppColors.bad))),
          const Icon(Icons.arrow_right_rounded, size: 18, color: AppColors.bad),
        ])),
        const SizedBox(width: 52),
      ]),
    ]);
  }
}
