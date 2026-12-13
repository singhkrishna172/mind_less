import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/three_d_widgets.dart';

class ExerciseScreen extends StatefulWidget {
  const ExerciseScreen({super.key});
  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> with TickerProviderStateMixin {
  int _selected = 0;
  bool _showHero = false;
  bool _tracking = false;
  bool _running = false;
  final ValueNotifier<int> _seconds = ValueNotifier<int>(0);
  Timer? _timer;

  int _totalSteps = 6420;
  double _totalDistanceKm = 4.8;
  int _totalCalories = 420;
  int _todayMinutes = 35;

  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat();

  final List<_Exercise> _items = const [
    _Exercise('Outdoor run', 'assets/images/Outdoor run.png', Icons.directions_run, Color(0xFF43C77A), 'Pace & distance'),
    _Exercise('Indoor run', 'assets/images/Indoor run.png', Icons.directions_run, AppColors.brand, 'Treadmill session'),
    _Exercise('Outdoor walk', 'assets/images/Outdoor walk.png', Icons.directions_walk, AppColors.cyan, 'Easy steady move'),
    _Exercise('Outdoor cycle', 'assets/images/Outdoor cycle.png', Icons.directions_bike, AppColors.blue, 'Ride & track'),
    _Exercise('Indoor cycle', 'assets/images/Indoor cycle.png', Icons.pedal_bike, AppColors.purple, 'Cadence workout'),
    _Exercise('Pool swim', 'assets/images/Pool Swim.png', Icons.pool, Color(0xFF33D6C3), 'Laps & time'),
  ];

  @override
  void dispose() {
    _timer?.cancel();
    _seconds.dispose();
    _pulse.dispose();
    super.dispose();
  }

  void _openHero(int index) {
    setState(() {
      _selected = index;
      _showHero = true;
      _tracking = false;
      _running = false;
    });
  }

  void _startTracking() {
    setState(() {
      _tracking = true;
      _running = true;
      _seconds.value = 0;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_running) _seconds.value = _seconds.value + 1;
    });
  }

  void _toggleRun() => setState(() => _running = !_running);

  void _finish() {
    final secs = _seconds.value;
    final minutes = (secs / 60).ceil();
    final dist = _distanceFor(_items[_selected].name, secs);
    final cal = _caloriesFor(_items[_selected].name, secs);
    final steps = _items[_selected].name.contains('run') || _items[_selected].name.contains('walk') ? (secs * 2) : 0;
    setState(() {
      _todayMinutes += minutes;
      _totalDistanceKm += dist;
      _totalCalories += cal;
      _totalSteps += steps;
      _running = false;
      _tracking = false;
      _showHero = true;
    });
    _timer?.cancel();
    _seconds.value = 0;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Workout saved - $minutes min, ${dist.toStringAsFixed(2)} km, $cal kcal'), behavior: SnackBarBehavior.floating));
  }

  double _distanceFor(String name, int secs) {
    final hours = secs / 3600.0;
    final speed = name.contains('run') ? 8.5 : name.contains('walk') ? 5.0 : name.contains('cycle') ? 18.0 : 2.0;
    return speed * hours;
  }

  int _caloriesFor(String name, int secs) {
    final mins = secs / 60.0;
    final perMin = name.contains('run') ? 10.0 : name.contains('walk') ? 4.5 : name.contains('cycle') ? 7.5 : 8.0;
    return (mins * perMin).round();
  }

  String _fmt(int s) {
    final h = (s ~/ 3600).toString().padLeft(2, '0');
    final m = ((s % 3600) ~/ 60).toString().padLeft(2, '0');
    final sec = (s % 60).toString().padLeft(2, '0');
    return h == '00' ? '$m:$sec' : '$h:$m:$sec';
  }

  String _pace(double km, int secs) {
    if (km <= 0.001) return "--'--\"";
    final paceSec = secs / km;
    final m = (paceSec ~/ 60).toString();
    final s = (paceSec % 60).round().toString().padLeft(2, '0');
    return "$m'$s\"";
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    if (_tracking) return _liveHud(t, _items[_selected]);
    if (_showHero) return _heroLaunch(t, _items[_selected]);
    return _gridView(t);
  }

  Widget _gridView(AppTokens t) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 120),
      children: [
        const SizedBox(height: 8),
        Text('Exercise', style: AppTheme.serif(fontSize: 40, color: t.text)),
        const SizedBox(height: 6),
        Text('Choose an activity and start moving.', style: AppTheme.sans(fontSize: 14, color: t.textMuted)),
        const SizedBox(height: 18),
        _summary(t),
        const SizedBox(height: 18),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _items.length,
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (context, i) {
              final active = i == _selected;
              return GestureDetector(
                onTap: () => setState(() => _selected = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: active ? AppColors.brand : t.glassFill,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: active ? AppColors.brandGlow : t.glassBorder),
                    boxShadow: active ? [BoxShadow(color: AppColors.brand.withValues(alpha: 0.28), blurRadius: 12, offset: const Offset(0, 4))] : null,
                  ),
                  child: Text(_items[i].name, style: AppTheme.sans(fontSize: 12, fontWeight: FontWeight.w700, color: active ? Colors.white : t.textMuted)),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 18),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 14, childAspectRatio: 0.82),
          itemBuilder: (context, i) => _exerciseCard(t, _items[i], i),
        ),
      ],
    );
  }

  Widget _summary(AppTokens t) {
    Widget stat(String label, String value) => Expanded(
      child: Column(children: [
        Text(value, style: AppTheme.sans(fontSize: 18, fontWeight: FontWeight.w700, color: t.text).copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
        const SizedBox(height: 4),
        Text(label, style: AppTheme.sans(fontSize: 11, color: t.textMuted)),
      ]),
    );
    return GlassContainer(
      radius: 20,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          Row(children: [
            stat('Minutes', '$_todayMinutes'),
            _vDivider(t),
            stat('Steps', '$_totalSteps'),
          ]),
          const SizedBox(height: 12),
          Container(height: 1, color: t.borderSoft),
          const SizedBox(height: 12),
          Row(children: [
            stat('Distance', '${_totalDistanceKm.toStringAsFixed(1)} km'),
            _vDivider(t),
            stat('Calories', '$_totalCalories'),
          ]),
        ],
      ),
    );
  }

  Widget _vDivider(AppTokens t) => Container(width: 1, height: 34, color: t.border);

  Widget _exerciseCard(AppTokens t, _Exercise e, int index) {
    final selected = index == _selected;
    return Tilt3DCard(
      borderRadius: BorderRadius.circular(20),
      onTap: () => _openHero(index),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppColors.brand.withValues(alpha: 0.7) : t.glassBorder, width: 1),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: t.isDark ? 0.35 : 0.12), blurRadius: 16, offset: const Offset(0, 10)),
            if (selected) BoxShadow(color: AppColors.brand.withValues(alpha: 0.18), blurRadius: 18),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                e.asset,
                fit: BoxFit.cover,
                alignment: const Alignment(0.15, -0.1),
                errorBuilder: (context, error, stack) => Container(color: t.cardAlt, alignment: Alignment.center, child: Icon(e.icon, color: e.accent, size: 40)),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black.withValues(alpha: 0.05), Colors.black.withValues(alpha: 0.10), Colors.black.withValues(alpha: 0.72)],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(center: const Alignment(-0.8, -0.8), radius: 1.2, colors: [Colors.black.withValues(alpha: 0.22), Colors.transparent]),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.28), borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.white.withValues(alpha: 0.18))),
                  child: Icon(Icons.north_east, size: 15, color: Colors.white.withValues(alpha: 0.9)),
                ),
              ),
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    width: 34,
                    height: 4,
                    decoration: BoxDecoration(color: e.accent, borderRadius: BorderRadius.circular(2), boxShadow: [BoxShadow(color: e.accent.withValues(alpha: 0.7), blurRadius: 8)]),
                  ),
                  const SizedBox(height: 8),
                  Text(e.name, style: AppTheme.sans(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(height: 2),
                  Text(e.subtitle, style: AppTheme.sans(fontSize: 11, color: Colors.white.withValues(alpha: 0.78))),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _heroLaunch(AppTokens t, _Exercise e) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
            child: Row(children: [
              GestureDetector(onTap: () => setState(() => _showHero = false), child: Icon(Icons.arrow_back_ios_new, size: 20, color: t.text)),
              const SizedBox(width: 10),
              Expanded(child: Text(e.name, style: AppTheme.serif(fontSize: 30, color: t.text))),
              GestureDetector(
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Workout settings coming soon'), behavior: SnackBarBehavior.floating)),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: t.glassFill, borderRadius: BorderRadius.circular(12), border: Border.all(color: t.glassBorder)),
                  child: Icon(Icons.tune, color: t.text, size: 20),
                ),
              ),
            ]),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(e.asset, fit: BoxFit.cover, alignment: const Alignment(0.15, -0.1), errorBuilder: (context, error, stack) => Container(color: t.card)),
                  DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.black.withValues(alpha: 0.10), Colors.black.withValues(alpha: 0.15), Colors.black.withValues(alpha: 0.78)], stops: const [0.0, 0.45, 1.0]))),
                  Positioned(top: 18, left: 18, child: _glassPill(icon: e.icon, label: e.subtitle, accent: e.accent)),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: GlassBlurSurface(
                      radius: 24,
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Text('Ready when you are', style: AppTheme.sans(fontSize: 13, color: Colors.white.withValues(alpha: 0.82))),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(e.name, style: AppTheme.serif(fontSize: 28, color: Colors.white)),
                                const SizedBox(height: 6),
                                GestureDetector(
                                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Goal setting coming soon'), behavior: SnackBarBehavior.floating)),
                                  child: Text('+ Set goal', style: AppTheme.sans(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.brandGlow)),
                                ),
                              ]),
                            ),
                            _GoButton(pulse: _pulse, onTap: _startTracking),
                          ],
                        ),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _glassPill({required IconData icon, required String label, required Color accent}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(999), border: Border.all(color: Colors.white.withValues(alpha: 0.18))),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 14, color: accent),
            const SizedBox(width: 8),
            Text(label, style: AppTheme.sans(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
          ]),
        ),
      ),
    );
  }

  Widget _liveHud(AppTokens t, _Exercise e) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(e.asset, fit: BoxFit.cover, alignment: const Alignment(0.15, -0.1), errorBuilder: (context, error, stack) => Container(color: t.card)),
            DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.black.withValues(alpha: 0.35), Colors.black.withValues(alpha: 0.45), Colors.black.withValues(alpha: 0.82)]))),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    GestureDetector(onTap: () { _timer?.cancel(); setState(() { _tracking = false; _showHero = true; _running = false; _seconds.value = 0; }); }, child: const Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.white)),
                    const SizedBox(width: 10),
                    Expanded(child: Text(e.name, style: AppTheme.serif(fontSize: 30, color: Colors.white))),
                    _glassPill(icon: Icons.circle, label: _running ? 'LIVE' : 'PAUSED', accent: _running ? AppColors.green : AppColors.brandGlow),
                  ]),
                  const Spacer(),
                  ValueListenableBuilder<int>(
                    valueListenable: _seconds,
                    builder: (context, secs, _) {
                      final dist = _distanceFor(e.name, secs);
                      final cal = _caloriesFor(e.name, secs);
                      final pace = _pace(dist, secs);
                      return Column(children: [
                        Text(_fmt(secs), style: AppTheme.sans(fontSize: 62, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: -1).copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
                        const SizedBox(height: 4),
                        Text('Duration', style: AppTheme.sans(fontSize: 13, color: Colors.white.withValues(alpha: 0.72))),
                        const SizedBox(height: 20),
                        Row(children: [
                          Expanded(child: _metricPill('Distance', '${dist.toStringAsFixed(2)} km')),
                          const SizedBox(width: 10),
                          Expanded(child: _metricPill('Pace', pace)),
                          const SizedBox(width: 10),
                          Expanded(child: _metricPill('Calories', '$cal kcal')),
                        ]),
                      ]);
                    },
                  ),
                  const SizedBox(height: 24),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Press3D(
                      onTap: _toggleRun,
                      depth: 3,
                      child: Container(
                        width: 74,
                        height: 74,
                        decoration: BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color.lerp(AppColors.brand, Colors.white, 0.18)!, AppColors.brand, const Color(0xFFC9652E)]), boxShadow: [BoxShadow(color: AppColors.brand.withValues(alpha: 0.45), blurRadius: 20, offset: const Offset(0, 8))], border: Border.all(color: Colors.white.withValues(alpha: 0.25))),
                        child: Icon(_running ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 38),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 18),
                  _FinishSlider(onFinish: _finish),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metricPill(String label, String value) {
    return GlassBlurSurface(
      radius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      tint: Colors.white.withValues(alpha: 0.10),
      child: Column(children: [
        Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.sans(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white).copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
        const SizedBox(height: 4),
        Text(label, style: AppTheme.sans(fontSize: 11, color: Colors.white.withValues(alpha: 0.72))),
      ]),
    );
  }
}

class _GoButton extends StatelessWidget {
  final AnimationController pulse;
  final VoidCallback onTap;
  const _GoButton({required this.pulse, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 112,
        height: 112,
        child: Stack(alignment: Alignment.center, children: [
          RepaintBoundary(
            child: AnimatedBuilder(
              animation: pulse,
              builder: (context, _) {
                return CustomPaint(size: const Size.square(112), painter: _RadarPainter(progress: pulse.value));
              },
            ),
          ),
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFF5A876), AppColors.brand, Color(0xFFC9652E)]),
              boxShadow: [BoxShadow(color: AppColors.brand.withValues(alpha: 0.55), blurRadius: 24, spreadRadius: 1), BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 10, offset: const Offset(0, 6))],
              border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
            ),
            alignment: Alignment.center,
            child: Text('GO', style: AppTheme.sans(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 1.2)),
          ),
        ]),
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  final double progress;
  _RadarPainter({required this.progress});
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    for (var i = 0; i < 3; i++) {
      final p = (progress + i / 3) % 1.0;
      final radius = 34 + p * 22;
      final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 1.4..color = AppColors.brandGlow.withValues(alpha: (1 - p) * 0.55);
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _RadarPainter old) => old.progress != progress;
}

class _FinishSlider extends StatefulWidget {
  final VoidCallback onFinish;
  const _FinishSlider({required this.onFinish});
  @override
  State<_FinishSlider> createState() => _FinishSliderState();
}

class _FinishSliderState extends State<_FinishSlider> {
  double _dx = 0;
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final max = c.maxWidth - 56;
      return Container(
        height: 56,
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.white.withValues(alpha: 0.16))),
        child: Stack(children: [
          Center(child: Text('Slide to finish', style: AppTheme.sans(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.82)))),
          Positioned(
            left: 4 + _dx,
            top: 4,
            bottom: 4,
            child: GestureDetector(
              onHorizontalDragUpdate: (d) { if (_done) return; setState(() => _dx = (_dx + d.delta.dx).clamp(0.0, max)); },
              onHorizontalDragEnd: (_) {
                if (_done) return;
                if (_dx > max * 0.82) { setState(() { _dx = max; _done = true; }); widget.onFinish(); }
                else { setState(() => _dx = 0); }
              },
              child: Container(
                width: 48,
                decoration: BoxDecoration(shape: BoxShape.circle, gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFF5A876), AppColors.brand]), boxShadow: [BoxShadow(color: AppColors.brand.withValues(alpha: 0.40), blurRadius: 10, offset: const Offset(0, 4))]),
                child: const Icon(Icons.stop_rounded, color: Colors.white),
              ),
            ),
          ),
        ]),
      );
    });
  }
}

class _Exercise {
  final String name;
  final String asset;
  final IconData icon;
  final Color accent;
  final String subtitle;
  const _Exercise(this.name, this.asset, this.icon, this.accent, this.subtitle);
}



