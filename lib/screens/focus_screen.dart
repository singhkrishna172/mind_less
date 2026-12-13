import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/three_d_widgets.dart';
import '../widgets/heart_mascot.dart';

class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});
  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> with TickerProviderStateMixin {
  final ValueNotifier<int> _remaining = ValueNotifier<int>(25 * 60);
  final ValueNotifier<bool> _running = ValueNotifier<bool>(false);
  final ValueNotifier<int> _mode = ValueNotifier<int>(0); // 0 focus 1 short 2 long
  final ValueNotifier<int> _completed = ValueNotifier<int>(2);
  Timer? _timer;

  late final AnimationController _breathe = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200))..repeat(reverse: true);
  late final AnimationController _dialPress = AnimationController(vsync: this, duration: const Duration(milliseconds: 120), reverseDuration: const Duration(milliseconds: 220));

  bool _dnd = true;
  bool _appBlock = false;

  @override
  void dispose() {
    _timer?.cancel();
    _remaining.dispose();
    _running.dispose();
    _mode.dispose();
    _completed.dispose();
    _breathe.dispose();
    _dialPress.dispose();
    super.dispose();
  }

  void _selectMode(int m) {
    _mode.value = m;
    _running.value = false;
    _timer?.cancel();
    _remaining.value = switch (m) { 0 => 25 * 60, 1 => 5 * 60, _ => 15 * 60 };
  }

  void _toggle() {
    if (_running.value) {
      _running.value = false;
      _timer?.cancel();
      _dialPress.reverse();
      return;
    }
    _running.value = true;
    _dialPress.forward();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remaining.value <= 1) {
        _timer?.cancel();
        _remaining.value = 0;
        _running.value = false;
        _dialPress.reverse();
        _completed.value = (_completed.value + 1).clamp(0, 4);
      } else {
        _remaining.value = _remaining.value - 1;
      }
    });
  }

  String _fmt(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final sec = (s % 60).toString().padLeft(2, '0');
    return '$m:$sec';
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 120),
      children: [
        const SizedBox(height: 8),
        Text('Mindless', style: AppTheme.serif(fontSize: 40, color: t.text)),
        const SizedBox(height: 18),
        _modePills(t),
        const SizedBox(height: 18),
        GlassContainer(
          radius: 30,
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 22),
          child: Column(
            children: [
              RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _breathe,
                  builder: (context, _) {
                    final breathe = 0.985 + (_breathe.value * 0.03);
                    final floatY = math.sin(_breathe.value * math.pi) * 4;
                    return Transform.translate(
                      offset: Offset(0, -floatY),
                      child: Transform.scale(scale: breathe, child: const HeartMascot3D(size: 180)),
                    );
                  },
                ),
              ),
              const SizedBox(height: 6),
              LayoutBuilder(builder: (context, c) {
                final dialSize = math.min(c.maxWidth * 0.78, 300.0);
                return _dial(t, dialSize);
              }),
              const SizedBox(height: 18),
              _sessionHearts(t),
              const SizedBox(height: 20),
              ValueListenableBuilder<bool>(
                valueListenable: _running,
                builder: (context, running, _) {
                  return Raised3DButton(
                    label: running ? 'PAUSE' : 'START',
                    onTap: _toggle,
                    width: 220,
                    height: 58,
                    color: AppColors.brand,
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _digitalWellbeing(t),
      ],
    );
  }

  Widget _modePills(AppTokens t) {
    const labels = ['Focus', 'Short Break', 'Long Break'];
    return ValueListenableBuilder<int>(
      valueListenable: _mode,
      builder: (context, mode, _) {
        return Wrap(
          spacing: 10,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: List.generate(labels.length, (i) {
            final active = i == mode;
            return GestureDetector(
              onTap: () => _selectMode(i),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: active ? AppColors.brand : t.glassFill,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: active ? AppColors.brandGlow : t.glassBorder),
                  boxShadow: active ? [BoxShadow(color: AppColors.brand.withValues(alpha: 0.30), blurRadius: 14, offset: const Offset(0, 4))] : null,
                ),
                child: Text(labels[i], style: AppTheme.sans(fontSize: 13, fontWeight: FontWeight.w700, color: active ? Colors.white : t.textMuted)),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _dial(AppTokens t, double size) {
    return RepaintBoundary(
      child: ValueListenableBuilder<int>(
        valueListenable: _remaining,
        builder: (context, remaining, _) {
          return ValueListenableBuilder<int>(
            valueListenable: _mode,
            builder: (context, mode, _) {
              final total = switch (mode) { 0 => 25 * 60, 1 => 5 * 60, _ => 15 * 60 };
              final progress = total == 0 ? 0.0 : (remaining / total).clamp(0.0, 1.0);
              return AnimatedBuilder(
                animation: _dialPress,
                builder: (context, _) {
                  final press = Curves.easeOutCubic.transform(_dialPress.value);
                  final depth = 10.0 - press * 4.0;
                  return Transform.translate(
                    offset: Offset(0, press * 3),
                    child: Container(
                      width: size,
                      height: size,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color.lerp(t.cardAlt, Colors.white, t.isDark ? 0.08 : 0.9)!, t.card, Color.lerp(t.card, Colors.black, t.isDark ? 0.35 : 0.08)!]),
                        border: Border.all(color: t.border.withValues(alpha: 0.9), width: 1.2),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withValues(alpha: t.isDark ? 0.55 : 0.16), blurRadius: depth * 2.2, offset: Offset(0, depth)),
                          BoxShadow(color: AppColors.brand.withValues(alpha: t.isDark ? 0.10 : 0.06), blurRadius: 24),
                          BoxShadow(color: Colors.white.withValues(alpha: t.isDark ? 0.06 : 0.9), blurRadius: 2, offset: const Offset(-2, -2)),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: CustomPaint(
                              size: Size.square(size - 28),
                              painter: _DialPainter(progress: 1 - progress, track: t.borderSoft, accent: AppColors.brand, dark: t.isDark),
                            ),
                          ),
                          Container(
                            width: size * 0.64,
                            height: size * 0.64,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(center: const Alignment(-0.3, -0.4), radius: 1.0, colors: [Color.lerp(t.card, Colors.white, t.isDark ? 0.10 : 0.95)!, t.card, Color.lerp(t.card, Colors.black, t.isDark ? 0.28 : 0.06)!]),
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: t.isDark ? 0.35 : 0.10), blurRadius: 12, offset: const Offset(0, 6))],
                              border: Border.all(color: t.borderSoft),
                            ),
                          ),
                          Text(
                            _fmt(remaining),
                            style: AppTheme.sans(fontSize: size * 0.2, fontWeight: FontWeight.w700, color: t.text, letterSpacing: -1).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _sessionHearts(AppTokens t) {
    return ValueListenableBuilder<int>(
      valueListenable: _completed,
      builder: (context, completed, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (i) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: AnimatedScale(duration: const Duration(milliseconds: 250), scale: i < completed ? 1.0 : 0.92, curve: Curves.easeOutCubic, child: SessionHeartDot(filled: i < completed, size: 30)),
          )),
        );
      },
    );
  }

  Widget _digitalWellbeing(AppTokens t) {
    Widget row(IconData icon, String label, String sub, bool value, ValueChanged<bool> onChanged) {
      return GlassContainer(
        radius: 16,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: AppColors.brand, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(label, style: AppTheme.sans(fontSize: 13, fontWeight: FontWeight.w600, color: t.text)),
                Text(sub, style: AppTheme.sans(fontSize: 11, color: t.textDim)),
              ]),
            ),
            Switch(value: value, onChanged: onChanged, activeTrackColor: AppColors.brand),
          ],
        ),
      );
    }
    return Column(
      children: [
        Row(children: [Text('Digital Wellbeing', style: AppTheme.sans(fontSize: 13, fontWeight: FontWeight.w700, color: t.textMuted))]),
        const SizedBox(height: 10),
        row(Icons.notifications_off_outlined, 'Do Not Disturb', 'Silence alerts during focus', _dnd, (v) => setState(() => _dnd = v)),
        const SizedBox(height: 8),
        row(Icons.app_blocking_outlined, 'App blocking', 'Limit distracting apps', _appBlock, (v) => setState(() => _appBlock = v)),
      ],
    );
  }
}

class _DialPainter extends CustomPainter {
  final double progress;
  final Color track;
  final Color accent;
  final bool dark;
  _DialPainter({required this.progress, required this.track, required this.accent, required this.dark});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    final bg = Paint()..style = PaintingStyle.stroke..strokeWidth = 10..color = track.withValues(alpha: dark ? 0.7 : 0.9)..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, bg);

    final tickPaint = Paint()..color = accent.withValues(alpha: 0.12);
    for (var i = 0; i < 60; i++) {
      final a = (i / 60) * math.pi * 2 - math.pi / 2;
      final isLong = i % 5 == 0;
      final inner = radius - (isLong ? 10 : 6);
      final outer = radius - 2;
      canvas.drawLine(Offset(center.dx + math.cos(a) * inner, center.dy + math.sin(a) * inner), Offset(center.dx + math.cos(a) * outer, center.dy + math.sin(a) * outer), tickPaint..strokeWidth = isLong ? 1.6 : 1.0);
    }

    final rect = Rect.fromCircle(center: center, radius: radius);
    final fg = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(startAngle: -math.pi / 2, endAngle: math.pi * 1.5, colors: [accent.withValues(alpha: 0.18), accent, AppColors.brandGlow], stops: const [0.0, 0.65, 1.0]).createShader(rect);
    canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * progress, false, fg);

    final knobAngle = -math.pi / 2 + math.pi * 2 * progress;
    final knobCenter = Offset(center.dx + math.cos(knobAngle) * radius, center.dy + math.sin(knobAngle) * radius);
    canvas.drawCircle(knobCenter, 5.5, Paint()..color = accent);
    canvas.drawCircle(knobCenter, 2.5, Paint()..color = dark ? Colors.black : Colors.white);
  }

  @override
  bool shouldRepaint(covariant _DialPainter old) => old.progress != progress || old.track != track || old.accent != accent || old.dark != dark;
}
