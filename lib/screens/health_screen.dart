import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/three_d_widgets.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key});
  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> with SingleTickerProviderStateMixin {
  bool _showData = false;
  late final AnimationController _ringCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..forward();

  @override
  void dispose() {
    _ringCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 320),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeOutCubic,
      child: _showData ? _HealthDataView(key: const ValueKey('data'), onBack: () => setState(() => _showData = false)) : _overview(t),
    );
  }

  Widget _overview(AppTokens t) {
    return ListView(
      key: const ValueKey('overview'),
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 120),
      children: [
        const SizedBox(height: 8),
        Text('Health', style: AppTheme.serif(fontSize: 40, color: t.text)),
        const SizedBox(height: 18),
        Tilt3DCard(
          borderRadius: BorderRadius.circular(28),
          child: GlassContainer(
            radius: 28,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Today', style: AppTheme.sans(fontSize: 14, fontWeight: FontWeight.w700, color: t.textMuted)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: AppColors.brand.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(999), border: Border.all(color: AppColors.brand.withValues(alpha: 0.25))),
                      child: Text('Live', style: AppTheme.sans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.brand)),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    SizedBox(
                      width: 160,
                      height: 160,
                      child: RepaintBoundary(
                        child: AnimatedBuilder(
                          animation: _ringCtrl,
                          builder: (context, _) {
                            final v = Curves.easeOutCubic.transform(_ringCtrl.value);
                            return CustomPaint(
                              painter: _RingsPainter(progress: v, dark: t.isDark),
                              child: Center(
                                child: Column(mainAxisSize: MainAxisSize.min, children: [
                                  Text('72', style: AppTheme.sans(fontSize: 28, fontWeight: FontWeight.w700, color: t.text).copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
                                  Text('BPM', style: AppTheme.sans(fontSize: 11, fontWeight: FontWeight.w700, color: t.textMuted, letterSpacing: 1.1)),
                                ]),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        _legend(t, AppColors.brand, 'Move', '420 / 600 kcal'),
                        const SizedBox(height: 10),
                        _legend(t, AppColors.green, 'Exercise', '25 / 45 min'),
                        const SizedBox(height: 10),
                        _legend(t, AppColors.blue, 'Stand', '8 / 12 hrs'),
                        const SizedBox(height: 14),
                        Text('Keep going — you\'re close to your move goal.', style: AppTheme.sans(fontSize: 12, color: t.textMuted, height: 1.4)),
                      ]),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(child: _miniVital(t, 'Heart rate', '72', 'bpm', Icons.favorite, AppColors.brand)),
            const SizedBox(width: 12),
            Expanded(child: _miniVital(t, 'Steps', '6,420', 'steps', Icons.directions_walk, AppColors.green)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _miniVital(t, 'Sleep', '7h 20m', 'last night', Icons.nightlight_round, AppColors.purple)),
            const SizedBox(width: 12),
            Expanded(child: _miniVital(t, 'Calories', '420', 'kcal', Icons.local_fire_department, AppColors.orange)),
          ],
        ),
        const SizedBox(height: 20),
        Press3D(
          onTap: () => setState(() => _showData = true),
          depth: 2,
          child: GlassContainer(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Row(
              children: [
                const IconBadge3D(icon: Icons.insights, color: AppColors.brand, size: 42),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Health Data', style: AppTheme.sans(fontSize: 16, fontWeight: FontWeight.w700, color: t.text)),
                  const SizedBox(height: 2),
                  Text('See all metrics and details', style: AppTheme.sans(fontSize: 12, color: t.textMuted)),
                ])),
                Icon(Icons.chevron_right, color: t.textDim),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _legend(AppTokens t, Color color, String label, String value) {
    return Row(children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: [BoxShadow(color: color.withValues(alpha: 0.45), blurRadius: 6)])),
      const SizedBox(width: 8),
      Expanded(child: Text(label, style: AppTheme.sans(fontSize: 13, color: t.textMuted))),
      Text(value, style: AppTheme.sans(fontSize: 12, fontWeight: FontWeight.w600, color: t.text).copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
    ]);
  }

  Widget _miniVital(AppTokens t, String label, String value, String unit, IconData icon, Color color) {
    return GlassContainer(
      radius: 20,
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [IconBadge3D(icon: icon, color: color, size: 34, iconSize: 18), const Spacer(), Icon(Icons.show_chart, size: 16, color: t.textDim)]),
        const SizedBox(height: 14),
        Text(label, style: AppTheme.sans(fontSize: 12, color: t.textMuted)),
        const SizedBox(height: 4),
        RichText(text: TextSpan(children: [
          TextSpan(text: value, style: AppTheme.sans(fontSize: 22, fontWeight: FontWeight.w700, color: t.text).copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
          TextSpan(text: ' $unit', style: AppTheme.sans(fontSize: 12, color: t.textMuted)),
        ])),
      ]),
    );
  }
}

class _RingsPainter extends CustomPainter {
  final double progress;
  final bool dark;
  _RingsPainter({required this.progress, required this.dark});
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final rings = [
      (radius: size.width * 0.46, width: 12.0, color: AppColors.brand, value: 0.70),
      (radius: size.width * 0.35, width: 12.0, color: AppColors.green, value: 0.56),
      (radius: size.width * 0.24, width: 12.0, color: AppColors.blue, value: 0.66),
    ];
    for (final r in rings) {
      final bg = Paint()..style = PaintingStyle.stroke..strokeWidth = r.width..color = r.color.withValues(alpha: dark ? 0.16 : 0.12)..strokeCap = StrokeCap.round;
      canvas.drawCircle(center, r.radius, bg);
      final rect = Rect.fromCircle(center: center, radius: r.radius);
      final sweep = (math.pi * 2) * r.value * progress;
      final fg = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r.width
        ..strokeCap = StrokeCap.round
        ..shader = SweepGradient(startAngle: -math.pi / 2, endAngle: math.pi * 1.5, colors: [Color.lerp(r.color, Colors.white, 0.35)!, r.color, Color.lerp(r.color, Colors.black, 0.2)!]).createShader(rect);
      canvas.drawArc(rect, -math.pi / 2, sweep, false, fg);
      final hl = Paint()..style = PaintingStyle.stroke..strokeWidth = 1.2..color = Colors.white.withValues(alpha: dark ? 0.16 : 0.35)..strokeCap = StrokeCap.round;
      canvas.drawArc(Rect.fromCircle(center: center, radius: r.radius + r.width * 0.22), -math.pi / 2, sweep, false, hl);
    }
  }

  @override
  bool shouldRepaint(covariant _RingsPainter old) => old.progress != progress || old.dark != dark;
}

class _HealthDataView extends StatelessWidget {
  final VoidCallback onBack;
  const _HealthDataView({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final rows = <_MetricRow>[
      _MetricRow('Profile', 'Your body metrics', Icons.person_outline, AppColors.brand, 'Name: Krishna\nAge: 24\nHeight: 175 cm\nWeight: 70 kg'),
      _MetricRow('Steps', '6,420 steps', Icons.directions_walk, AppColors.green, 'Today: 6,420 steps\nGoal: 10,000\nDistance: 4.8 km'),
      _MetricRow('Distance', '4.8 km', Icons.route, AppColors.teal, 'Walking + running distance today.\nWeekly avg: 5.2 km'),
      _MetricRow('Calories', '420 kcal', Icons.local_fire_department, AppColors.orange, 'Active calories: 420 kcal\nResting: 1,420 kcal'),
      _MetricRow('Sleep', '7h 20m', Icons.nightlight_round, AppColors.purple, 'Last night: 7h 20m\nDeep: 1h 40m\nREM: 1h 30m'),
      _MetricRow('Menstrual period', 'Cycle tracking', Icons.water_drop_outlined, AppColors.rose, 'No cycle data added.\nTrack your period to see insights.'),
      _MetricRow('Exercise', '35 min', Icons.fitness_center, AppColors.blue, 'Today: 35 min\nSessions: 2\nWeekly: 210 min'),
      _MetricRow('Heart health', '72 bpm', Icons.favorite_border, AppColors.rose, 'Resting heart rate: 72 bpm\nRange today: 58–118 bpm'),
      _MetricRow('Stress', 'Low', Icons.self_improvement, AppColors.teal, 'Current stress: Low\nTake a breathing break when needed.'),
      _MetricRow('Oxygen saturation', '98%', Icons.bloodtype_outlined, AppColors.blue, 'SpO₂: 98%\nNormal range: 95–100%'),
      _MetricRow('Weight', '70 kg', Icons.monitor_weight_outlined, AppColors.weightMint, 'Current: 70 kg\nTrend: stable this month'),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 120),
      children: [
        Row(children: [
          GestureDetector(onTap: onBack, behavior: HitTestBehavior.opaque, child: Padding(padding: const EdgeInsets.all(4), child: Icon(Icons.arrow_back_ios_new, size: 20, color: t.text))),
          const SizedBox(width: 8),
          Text('Health Data', style: AppTheme.serif(fontSize: 34, color: t.text)),
        ]),
        const SizedBox(height: 16),
        ...rows.map((r) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _DataRow(row: r, onTap: () => _showDetail(context, r)),
        )),
      ],
    );
  }

  void _showDetail(BuildContext context, _MetricRow row) {
    final t = AppTokens.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(24, 14, 24, 24 + MediaQuery.of(context).padding.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: t.border, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 18),
              Row(children: [IconBadge3D(icon: row.icon, color: row.color, size: 44, iconSize: 22), const SizedBox(width: 12), Text(row.title, style: AppTheme.serif(fontSize: 30, color: t.text))]),
              const SizedBox(height: 16),
              GlassContainer(
                radius: 20,
                padding: const EdgeInsets.all(18),
                child: SizedBox(width: double.infinity, child: Text(row.detail, style: AppTheme.sans(fontSize: 15, color: t.text, height: 1.6))),
              ),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity, child: Raised3DButton(label: 'DONE', onTap: () => Navigator.pop(context), width: double.infinity, height: 52, color: AppColors.brand)),
            ],
          ),
        );
      },
    );
  }
}

class _DataRow extends StatelessWidget {
  final _MetricRow row;
  final VoidCallback onTap;
  const _DataRow({required this.row, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return Press3D(
      onTap: onTap,
      depth: 2,
      child: GlassContainer(
        radius: 18,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(children: [
          IconBadge3D(icon: row.icon, color: row.color, size: 40, iconSize: 20),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(row.title, style: AppTheme.sans(fontSize: 15, fontWeight: FontWeight.w600, color: t.text)),
            const SizedBox(height: 2),
            Text(row.value, style: AppTheme.sans(fontSize: 12, color: t.textMuted)),
          ])),
          Icon(Icons.chevron_right, color: t.textDim),
        ]),
      ),
    );
  }
}

class _MetricRow {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String detail;
  const _MetricRow(this.title, this.value, this.icon, this.color, this.detail);
}
