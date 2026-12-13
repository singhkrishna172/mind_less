import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../widgets/three_d_widgets.dart';

class MeScreen extends StatefulWidget {
  const MeScreen({super.key});
  @override
  State<MeScreen> createState() => _MeScreenState();
}

class _MeScreenState extends State<MeScreen> {
  bool _appLock = false;
  bool _dailyLimits = true;
  bool _bedtime = true;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final controller = ThemeScope.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 120),
      children: [
        const SizedBox(height: 8),
        Text('Me', style: AppTheme.serif(fontSize: 40, color: t.text)),
        const SizedBox(height: 18),
        _profileCard(t),
        const SizedBox(height: 22),
        _sectionTitle(t, 'Achievements'),
        const SizedBox(height: 12),
        _achievements(t),
        const SizedBox(height: 22),
        _sectionTitle(t, 'Records'),
        const SizedBox(height: 10),
        _navRow(t, Icons.favorite_border, AppColors.brand, 'Health data', 'Vitals, sleep, and body metrics', () => _showInfo(context, 'Health data', 'Open the Health tab to view all your metrics, trends, and details.')),
        const SizedBox(height: 10),
        _navRow(t, Icons.fitness_center, AppColors.brandGlow, 'Exercise record', 'Workouts and activity history', () => _showInfo(context, 'Exercise record', 'Your recent workouts appear here.\n\nThis week: 5 sessions\nTotal: 210 min\nCalories: 1,860 kcal')),
        const SizedBox(height: 22),
        _sectionTitle(t, 'Settings'),
        const SizedBox(height: 10),
        _toggleRow(t, Icons.lock_outline, AppColors.brand, 'App Lock', 'Protect Mindless with device lock', _appLock, (v) => setState(() => _appLock = v)),
        const SizedBox(height: 10),
        _toggleRow(t, Icons.timelapse, AppColors.orange, 'Daily Limits', 'Set healthy app usage limits', _dailyLimits, (v) => setState(() => _dailyLimits = v)),
        const SizedBox(height: 10),
        _toggleRow(t, Icons.bedtime_outlined, AppColors.purple, 'Bedtime Reminder', 'Wind down at your chosen time', _bedtime, (v) => setState(() => _bedtime = v)),
        const SizedBox(height: 10),
        _themeRow(t, controller),
        const SizedBox(height: 20),
        Text('Mindless v1.0.0', textAlign: TextAlign.center, style: AppTheme.sans(fontSize: 12, color: t.textDim)),
      ],
    );
  }

  Widget _sectionTitle(AppTokens t, String text) => Text(text, style: AppTheme.sans(fontSize: 13, fontWeight: FontWeight.w700, color: t.textMuted, letterSpacing: 0.3));

  Widget _profileCard(AppTokens t) {
    return GlassContainer(
      radius: 24,
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFF7BC8E), AppColors.brand, Color(0xFFC9652E)]),
              boxShadow: [BoxShadow(color: AppColors.brand.withValues(alpha: 0.35), blurRadius: 16, offset: const Offset(0, 6))],
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Krishna', style: AppTheme.sans(fontSize: 20, fontWeight: FontWeight.w700, color: t.text)),
              const SizedBox(height: 4),
              Text('Stay calm. Stay consistent.', style: AppTheme.sans(fontSize: 13, color: t.textMuted)),
            ]),
          ),
          GlassContainer(
            radius: 14,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            shadows: const [],
            child: Column(children: [
              Text('7', style: AppTheme.sans(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.brand)),
              Text('day streak', style: AppTheme.sans(fontSize: 9, color: t.textMuted)),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _achievements(AppTokens t) {
    final items = const [
      _Badge('7-Day\nStreak', Icons.local_fire_department, [Color(0xFFFFC98A), AppColors.brand, Color(0xFFB85A28)]),
      _Badge('Focus\nMaster', Icons.spa, [Color(0xFFF5D0B8), Color(0xFFE07A3A), Color(0xFFC9652E)]),
      _Badge('Early\nBird', Icons.wb_sunny, [Color(0xFFFFD59A), Color(0xFFF0A04B), Color(0xFFCC6A1A)]),
      _Badge('Step\nStar', Icons.directions_walk, [Color(0xFFF2C8AE), Color(0xFFD96D2D), Color(0xFF9A3E10)]),
    ];
    return SizedBox(
      height: 156,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (context, index) => const SizedBox(width: 14),
        itemBuilder: (context, i) => _Medallion(badge: items[i]),
      ),
    );
  }

  Widget _navRow(AppTokens t, IconData icon, Color color, String title, String subtitle, VoidCallback onTap) {
    return Press3D(
      onTap: onTap,
      depth: 2,
      child: GlassContainer(
        radius: 18,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(children: [
          IconBadge3D(icon: icon, color: color, size: 40, iconSize: 20),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: AppTheme.sans(fontSize: 15, fontWeight: FontWeight.w600, color: t.text)),
            const SizedBox(height: 2),
            Text(subtitle, style: AppTheme.sans(fontSize: 12, color: t.textMuted)),
          ])),
          Icon(Icons.chevron_right, color: t.textDim),
        ]),
      ),
    );
  }

  Widget _toggleRow(AppTokens t, IconData icon, Color color, String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return GlassContainer(
      radius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(children: [
        IconBadge3D(icon: icon, color: color, size: 40, iconSize: 20),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: AppTheme.sans(fontSize: 15, fontWeight: FontWeight.w600, color: t.text)),
          const SizedBox(height: 2),
          Text(subtitle, style: AppTheme.sans(fontSize: 12, color: t.textMuted)),
        ])),
        Switch(value: value, onChanged: onChanged, activeTrackColor: AppColors.brand),
      ]),
    );
  }

  Widget _themeRow(AppTokens t, ThemeController controller) {
    return GlassContainer(
      radius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(children: [
        const IconBadge3D(icon: Icons.dark_mode_outlined, color: AppColors.brand, size: 40, iconSize: 20),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Theme', style: AppTheme.sans(fontSize: 15, fontWeight: FontWeight.w600, color: t.text)),
          const SizedBox(height: 2),
          Text(controller.mode == ThemeMode.dark ? 'Dark mode' : 'Light mode', style: AppTheme.sans(fontSize: 12, color: t.textMuted)),
        ])),
        _ThemePill(controller: controller),
      ]),
    );
  }

  void _showInfo(BuildContext context, String title, String body) {
    final t = AppTokens.of(context);
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(24, 14, 24, 24 + MediaQuery.of(context).padding.bottom),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: t.border, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 18),
          Text(title, style: AppTheme.serif(fontSize: 30, color: t.text)),
          const SizedBox(height: 12),
          Text(body, style: AppTheme.sans(fontSize: 15, color: t.textMuted, height: 1.6)),
          const SizedBox(height: 18),
          SizedBox(width: double.infinity, child: Raised3DButton(label: 'CLOSE', onTap: () => Navigator.pop(context), width: double.infinity, height: 52, color: AppColors.brand)),
        ]),
      ),
    );
  }
}

class _ThemePill extends StatelessWidget {
  final ThemeController controller;
  const _ThemePill({required this.controller});
  @override
  Widget build(BuildContext context) {
    final isDark = controller.mode == ThemeMode.dark;
    return GestureDetector(
      onTap: controller.toggleDarkLight,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeInOutQuart,
        width: 74,
        height: 38,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: isDark ? const Color(0xFF4A352B) : AppColors.brand.withValues(alpha: 0.16),
          border: Border.all(color: isDark ? AppColors.brand.withValues(alpha: 0.45) : AppColors.brand.withValues(alpha: 0.25)),
          boxShadow: [BoxShadow(color: AppColors.brand.withValues(alpha: 0.12), blurRadius: 10)],
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeInOutQuart,
          alignment: isDark ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark ? AppColors.brand : Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 6, offset: const Offset(0, 2))],
            ),
            child: Icon(isDark ? Icons.dark_mode : Icons.light_mode, size: 16, color: isDark ? Colors.white : AppColors.brand),
          ),
        ),
      ),
    );
  }
}

class _Badge {
  final String label;
  final IconData icon;
  final List<Color> colors;
  const _Badge(this.label, this.icon, this.colors);
}

class _Medallion extends StatefulWidget {
  final _Badge badge;
  const _Medallion({required this.badge});
  @override
  State<_Medallion> createState() => _MedallionState();
}

class _MedallionState extends State<_Medallion> {
  double _rx = 0;
  double _ry = 0;

  void _reset() => setState(() { _rx = 0; _ry = 0; });

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return GestureDetector(
      onPanUpdate: (d) {
        setState(() {
          _ry = (_ry + d.delta.dx * 0.01).clamp(-0.35, 0.35);
          _rx = (_rx - d.delta.dy * 0.01).clamp(-0.35, 0.35);
        });
      },
      onPanEnd: (_) => _reset(),
      onPanCancel: _reset,
      child: SizedBox(
        width: 112,
        child: Column(
          children: [
            GlassContainer(
              radius: 56,
              padding: const EdgeInsets.all(8),
              child: TweenAnimationBuilder<Offset>(
                tween: Tween(begin: Offset(_rx, _ry), end: Offset(_rx, _ry)),
                duration: const Duration(milliseconds: 120),
                builder: (context, value, child) {
                  final m = Matrix4.identity()..setEntry(3, 2, 0.001)..rotateX(_rx)..rotateY(_ry);
                  return Transform(
                    alignment: Alignment.center,
                    transform: m,
                    child: Container(
                      width: 82,
                      height: 82,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: widget.badge.colors),
                        boxShadow: [
                          BoxShadow(color: widget.badge.colors.last.withValues(alpha: 0.45), blurRadius: 16, offset: const Offset(0, 10)),
                          BoxShadow(color: AppColors.brand.withValues(alpha: 0.18), blurRadius: 14),
                          BoxShadow(color: Colors.white.withValues(alpha: t.isDark ? 0.10 : 0.7), blurRadius: 1, offset: const Offset(-2, -2)),
                        ],
                        border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 1.2),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(width: 64, height: 64, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white.withValues(alpha: 0.25), width: 1))),
                          Icon(widget.badge.icon, color: Colors.white, size: 32),
                          Positioned(top: 10, left: 16, child: Container(width: 18, height: 7, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(8)))),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Text(widget.badge.label, textAlign: TextAlign.center, style: AppTheme.sans(fontSize: 12, fontWeight: FontWeight.w600, color: t.textMuted, height: 1.25)),
          ],
        ),
      ),
    );
  }
}





