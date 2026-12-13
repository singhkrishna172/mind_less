import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HeartMascot3D extends StatelessWidget {
  final double size;
  final bool sleeping;
  final double bounce;
  const HeartMascot3D({super.key, this.size = 220, this.sleeping = false, this.bounce = 0});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return RepaintBoundary(
      child: SizedBox(
        width: size,
        height: size + 26,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
              bottom: 0,
              child: Container(
                width: size * 0.52,
                height: size * 0.12,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(color: AppColors.brand.withValues(alpha: t.isDark ? 0.18 : 0.12), blurRadius: 22, spreadRadius: 2),
                    BoxShadow(color: Colors.black.withValues(alpha: t.isDark ? 0.40 : 0.16), blurRadius: 18, spreadRadius: 1),
                  ],
                ),
              ),
            ),
            Transform.translate(
              offset: Offset(0, -bounce),
              child: CustomPaint(size: Size(size, size), painter: _HeartPainter(dark: t.isDark, sleeping: sleeping)),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeartPainter extends CustomPainter {
  final bool dark;
  final bool sleeping;
  _HeartPainter({required this.dark, required this.sleeping});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final heartPath = Path();
    heartPath.moveTo(w * 0.5, h * 0.86);
    heartPath.cubicTo(w * 0.12, h * 0.64, w * 0.04, h * 0.38, w * 0.18, h * 0.24);
    heartPath.cubicTo(w * 0.30, h * 0.12, w * 0.46, h * 0.14, w * 0.5, h * 0.28);
    heartPath.cubicTo(w * 0.54, h * 0.14, w * 0.70, h * 0.12, w * 0.82, h * 0.24);
    heartPath.cubicTo(w * 0.96, h * 0.38, w * 0.88, h * 0.64, w * 0.5, h * 0.86);
    heartPath.close();

    for (var i = 10; i >= 1; i--) {
      final p = Paint()..color = Color.lerp(const Color(0xFF8A3A1A), const Color(0xFF3D160A), i / 10)!.withValues(alpha: 0.92);
      canvas.save();
      canvas.translate(0, i * 1.4);
      canvas.drawPath(heartPath, p);
      canvas.restore();
    }

    final bodyRect = Rect.fromLTWH(0, 0, w, h);
    final bodyPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.35, -0.45),
        radius: 1.0,
        colors: [Color(0xFFFFE8D8), Color(0xFFF7BC8E), Color(0xFFE07A45), Color(0xFFB85A28)],
        stops: [0.0, 0.28, 0.68, 1.0],
      ).createShader(bodyRect);
    canvas.drawPath(heartPath, bodyPaint);

    final rim = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.white.withValues(alpha: 0.78), Colors.white.withValues(alpha: 0.0), const Color(0xFFFFC9A8).withValues(alpha: 0.40)]).createShader(bodyRect);
    canvas.drawPath(heartPath, rim);

    final inner = Paint()
      ..shader = RadialGradient(center: const Alignment(0.5, 0.55), radius: 0.9, colors: [Colors.transparent, const Color(0xFF6E2A10).withValues(alpha: 0.35)]).createShader(bodyRect);
    canvas.drawPath(heartPath, inner);

    final gloss = Path()..addOval(Rect.fromCenter(center: Offset(w * 0.34, h * 0.34), width: w * 0.26, height: h * 0.18));
    canvas.drawPath(gloss, Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.white.withValues(alpha: 0.80), Colors.white.withValues(alpha: 0.0)]).createShader(Rect.fromLTWH(0, 0, w, h)));

    final eyePaint = Paint()..color = const Color(0xFF3F1D12);
    if (sleeping) {
      final left = Path()..moveTo(w * 0.36, h * 0.48)..quadraticBezierTo(w * 0.41, h * 0.51, w * 0.46, h * 0.48);
      final right = Path()..moveTo(w * 0.54, h * 0.48)..quadraticBezierTo(w * 0.59, h * 0.51, w * 0.64, h * 0.48);
      final stroke = Paint()..color = const Color(0xFF3F1D12)..style = PaintingStyle.stroke..strokeWidth = 2.6..strokeCap = StrokeCap.round;
      canvas.drawPath(left, stroke);
      canvas.drawPath(right, stroke);
    } else {
      canvas.drawCircle(Offset(w * 0.41, h * 0.47), w * 0.028, eyePaint);
      canvas.drawCircle(Offset(w * 0.59, h * 0.47), w * 0.028, eyePaint);
      canvas.drawCircle(Offset(w * 0.402, h * 0.462), w * 0.009, Paint()..color = Colors.white);
      canvas.drawCircle(Offset(w * 0.582, h * 0.462), w * 0.009, Paint()..color = Colors.white);
    }

    final smile = Path()..moveTo(w * 0.44, h * 0.56)..quadraticBezierTo(w * 0.5, h * 0.61, w * 0.56, h * 0.56);
    canvas.drawPath(smile, Paint()..color = const Color(0xFF4A2416)..style = PaintingStyle.stroke..strokeWidth = 2.4..strokeCap = StrokeCap.round);

    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.33, h * 0.54), width: w * 0.1, height: h * 0.05), Paint()..color = const Color(0xFFFFC9A8).withValues(alpha: 0.42));
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.67, h * 0.54), width: w * 0.1, height: h * 0.05), Paint()..color = const Color(0xFFFFC9A8).withValues(alpha: 0.42));
  }

  @override
  bool shouldRepaint(covariant _HeartPainter old) => old.dark != dark || old.sleeping != sleeping;
}

class SessionHeartDot extends StatelessWidget {
  final bool filled;
  final double size;
  const SessionHeartDot({super.key, required this.filled, this.size = 28});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _MiniHeartPainter(filled: filled, dim: t.textDim)),
    );
  }
}

class _MiniHeartPainter extends CustomPainter {
  final bool filled;
  final Color dim;
  _MiniHeartPainter({required this.filled, required this.dim});
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final p = Path();
    p.moveTo(w * 0.5, h * 0.82);
    p.cubicTo(w * 0.12, h * 0.58, w * 0.08, h * 0.32, w * 0.24, h * 0.2);
    p.cubicTo(w * 0.36, h * 0.1, w * 0.48, h * 0.16, w * 0.5, h * 0.28);
    p.cubicTo(w * 0.52, h * 0.16, w * 0.64, h * 0.1, w * 0.76, h * 0.2);
    p.cubicTo(w * 0.92, h * 0.32, w * 0.88, h * 0.58, w * 0.5, h * 0.82);
    p.close();
    if (filled) {
      final paint = Paint()..shader = const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFF8C9A8), AppColors.brand, Color(0xFFB85A28)]).createShader(Offset.zero & size);
      canvas.drawPath(p, paint);
      canvas.drawPath(p, Paint()..style = PaintingStyle.stroke..strokeWidth = 0.8..color = Colors.white.withValues(alpha: 0.28));
    } else {
      canvas.drawPath(p, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.2..color = dim.withValues(alpha: 0.45));
    }
  }

  @override
  bool shouldRepaint(covariant _MiniHeartPainter old) => old.filled != filled || old.dim != dim;
}
