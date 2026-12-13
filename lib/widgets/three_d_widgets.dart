import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GlassContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final bool strong;
  final Color? tint;
  final List<BoxShadow>? shadows;
  const GlassContainer({super.key, required this.child, this.padding, this.radius = 20, this.strong = false, this.tint, this.shadows});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final base = tint ?? (strong ? t.glassFillStrong : t.glassFill);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(base, Colors.white, t.isDark ? 0.14 : 0.30)!,
            base,
            Color.lerp(base, AppColors.brand, t.isDark ? 0.08 : 0.05)!,
            Color.lerp(base, Colors.black, t.isDark ? 0.10 : 0.03)!,
          ],
          stops: const [0.0, 0.42, 0.78, 1.0],
        ),
        border: Border.all(color: t.glassBorder, width: 1),
        boxShadow: shadows ?? [
          ...t.cardShadow,
          BoxShadow(color: AppColors.brand.withValues(alpha: t.isDark ? 0.08 : 0.05), blurRadius: 18, spreadRadius: -2),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: [
            Positioned(
              top: -20,
              left: -10,
              child: Container(
                width: radius * 3.2,
                height: radius * 1.6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(radius * 2),
                  gradient: RadialGradient(
                    center: const Alignment(-0.2, -0.4),
                    radius: 1.0,
                    colors: [Colors.white.withValues(alpha: t.isDark ? 0.16 : 0.55), Colors.white.withValues(alpha: 0.0)],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 16,
              right: 16,
              child: Container(
                height: 1.2,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.transparent, t.glassHighlight, Colors.white.withValues(alpha: t.isDark ? 0.18 : 0.85), t.glassHighlight, Colors.transparent]),
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 14,
              bottom: 14,
              child: Container(
                width: 1,
                decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.white.withValues(alpha: t.isDark ? 0.10 : 0.45), Colors.transparent])),
              ),
            ),
            Padding(padding: EdgeInsets.zero, child: child),
          ],
        ),
      ),
    );
  }
}

class GlassBlurSurface extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final double sigma;
  final Color? tint;
  const GlassBlurSurface({super.key, required this.child, this.padding, this.radius = 24, this.sigma = 16, this.tint});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final fill = tint ?? (t.isDark ? Colors.white.withValues(alpha: 0.08) : Colors.white.withValues(alpha: 0.62));
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(fill, Colors.white, t.isDark ? 0.10 : 0.26)!,
                fill,
                Color.lerp(fill, AppColors.brand, t.isDark ? 0.07 : 0.04)!,
              ],
              stops: const [0.0, 0.55, 1.0],
            ),
            border: Border.all(color: t.glassBorder, width: 1),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: t.isDark ? 0.30 : 0.10), blurRadius: 24, offset: const Offset(0, 10)),
              BoxShadow(color: AppColors.brand.withValues(alpha: t.isDark ? 0.10 : 0.06), blurRadius: 20, spreadRadius: -2),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                top: -24,
                left: -8,
                child: Container(
                  width: radius * 4,
                  height: radius * 2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius * 2),
                    gradient: RadialGradient(colors: [Colors.white.withValues(alpha: t.isDark ? 0.18 : 0.52), Colors.white.withValues(alpha: 0.0)]),
                  ),
                ),
              ),
              Positioned(
                right: -10,
                bottom: -10,
                child: Container(
                  width: radius * 2.2,
                  height: radius * 2.2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(colors: [AppColors.brand.withValues(alpha: t.isDark ? 0.14 : 0.10), AppColors.brand.withValues(alpha: 0.0)]),
                  ),
                ),
              ),
              Positioned(top: 0, left: 18, right: 18, child: Container(height: 1.2, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, Colors.white.withValues(alpha: t.isDark ? 0.30 : 0.95), Colors.transparent])))),
              Positioned(left: 0, top: 16, bottom: 16, child: Container(width: 1, decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.white.withValues(alpha: t.isDark ? 0.14 : 0.55), Colors.transparent])))),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class Press3D extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double depth;
  final bool enabled;
  const Press3D({super.key, required this.child, this.onTap, this.depth = 5, this.enabled = true});

  @override
  State<Press3D> createState() => _Press3DState();
}

class _Press3DState extends State<Press3D> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 110), reverseDuration: const Duration(milliseconds: 180));
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  void _down(TapDownDetails _) { if (widget.enabled) _c.forward(); }
  void _up([_]) { if (widget.enabled) _c.reverse(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _down,
      onTapUp: _up,
      onTapCancel: _up,
      onTap: widget.enabled ? widget.onTap : null,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) {
          final t = Curves.easeOutCubic.transform(_c.value);
          return Transform.translate(offset: Offset(0, widget.depth * t), child: child);
        },
        child: widget.child,
      ),
    );
  }
}

class Tilt3DCard extends StatefulWidget {
  final Widget child;
  final double maxTilt;
  final VoidCallback? onTap;
  final BorderRadius borderRadius;
  const Tilt3DCard({super.key, required this.child, this.maxTilt = 0.10, this.onTap, this.borderRadius = const BorderRadius.all(Radius.circular(24))});

  @override
  State<Tilt3DCard> createState() => _Tilt3DCardState();
}

class _Tilt3DCardState extends State<Tilt3DCard> with SingleTickerProviderStateMixin {
  double _rx = 0;
  double _ry = 0;
  late final AnimationController _reset = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
  double _fromRx = 0;
  double _fromRy = 0;

  @override
  void dispose() { _reset.dispose(); super.dispose(); }

  void _onPanUpdate(DragUpdateDetails d, Size size) {
    final dx = (d.localPosition.dx / size.width - 0.5).clamp(-0.5, 0.5);
    final dy = (d.localPosition.dy / size.height - 0.5).clamp(-0.5, 0.5);
    setState(() {
      _ry = dx * widget.maxTilt * 2;
      _rx = -dy * widget.maxTilt * 2;
    });
  }

  void _onEnd([_]) {
    _fromRx = _rx;
    _fromRy = _ry;
    _reset.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final size = Size(constraints.maxWidth, constraints.maxHeight.isFinite ? constraints.maxHeight : 200);
      return GestureDetector(
        onTap: widget.onTap,
        onPanUpdate: (d) => _onPanUpdate(d, size),
        onPanEnd: _onEnd,
        onPanCancel: _onEnd,
        child: AnimatedBuilder(
          animation: _reset,
          builder: (context, child) {
            final t = Curves.easeOutCubic.transform(_reset.value);
            final arx = _reset.isAnimating ? _fromRx * (1 - t) : _rx;
            final ary = _reset.isAnimating ? _fromRy * (1 - t) : _ry;
            final m = Matrix4.identity()..setEntry(3, 2, 0.001)..rotateX(arx)..rotateY(ary);
            return Transform(alignment: Alignment.center, transform: m, child: child);
          },
          child: widget.child,
        ),
      );
    });
  }
}

class BeveledSurface extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final double depth;
  final Gradient? gradient;
  const BeveledSurface({super.key, required this.child, this.radius = 24, this.padding, this.color, this.depth = 10, this.gradient});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final base = color ?? t.card;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: gradient ?? LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color.lerp(base, Colors.white, t.isDark ? 0.10 : 0.65)!, base, Color.lerp(base, Colors.black, t.isDark ? 0.25 : 0.08)!]),
        border: Border.all(color: t.border.withValues(alpha: t.isDark ? 0.9 : 0.8)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: t.isDark ? 0.55 : 0.16), blurRadius: depth * 2, offset: Offset(0, depth)),
          BoxShadow(color: Colors.white.withValues(alpha: t.isDark ? 0.06 : 0.9), blurRadius: 2, offset: const Offset(-1, -1)),
        ],
      ),
      child: child,
    );
  }
}

class Raised3DButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color? color;
  final double width;
  final double height;
  final IconData? icon;
  const Raised3DButton({super.key, required this.label, this.onTap, this.color, this.width = 180, this.height = 58, this.icon});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final base = color ?? (t.isDark ? const Color(0xFF3A2D27) : const Color(0xFFFFF7F2));
    final top = Color.lerp(base, Colors.white, t.isDark ? 0.10 : 0.75)!;
    final bottom = Color.lerp(base, Colors.black, t.isDark ? 0.35 : 0.08)!;
    final accent = color != null;
    return Press3D(
      onTap: onTap,
      depth: 4,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(height / 2),
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: accent ? [Color.lerp(base, Colors.white, 0.18)!, base, Color.lerp(base, Colors.black, 0.18)!] : [top, base, bottom]),
          border: Border.all(color: accent ? Color.lerp(base, Colors.white, 0.25)! : t.border.withValues(alpha: 0.9)),
          boxShadow: [
            BoxShadow(color: (accent ? base : Colors.black).withValues(alpha: accent ? 0.38 : (t.isDark ? 0.55 : 0.16)), blurRadius: 16, offset: const Offset(0, 8)),
            BoxShadow(color: Colors.white.withValues(alpha: t.isDark ? 0.06 : 0.8), blurRadius: 1, offset: const Offset(0, -1)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, color: accent ? Colors.white : t.text, size: 18), const SizedBox(width: 8)],
            Text(label, style: AppTheme.sans(fontSize: 16, fontWeight: FontWeight.w700, color: accent ? Colors.white : t.text, letterSpacing: 1.2)),
          ],
        ),
      ),
    );
  }
}

class IconBadge3D extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;
  const IconBadge3D({super.key, required this.icon, required this.color, this.size = 40, this.iconSize = 20});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color.lerp(color, Colors.white, 0.35)!, color, Color.lerp(color, Colors.black, 0.25)!]),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.35), blurRadius: 10, offset: const Offset(0, 4)),
          BoxShadow(color: Colors.black.withValues(alpha: t.isDark ? 0.4 : 0.12), blurRadius: 6, offset: const Offset(0, 3)),
        ],
        border: Border.all(color: Colors.white.withValues(alpha: t.isDark ? 0.12 : 0.5), width: 0.8),
      ),
      child: Icon(icon, color: Colors.white, size: iconSize),
    );
  }
}

class AmbientGlow extends StatelessWidget {
  final Color color;
  final double size;
  const AmbientGlow({super.key, required this.color, required this.size});
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
        child: Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
      ),
    );
  }
}
