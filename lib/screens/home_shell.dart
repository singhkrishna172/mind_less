import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/three_d_widgets.dart';
import 'focus_screen.dart';
import 'health_screen.dart';
import 'exercise_screen.dart';
import 'me_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final _pages = const [
    FocusScreen(),
    HealthScreen(),
    ExerciseScreen(),
    MeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return Scaffold(
      backgroundColor: t.bg,
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: t.isDark
                      ? const [Color(0xFF0A0908), Color(0xFF120E0C), Color(0xFF0A0908)]
                      : const [Color(0xFFF8F5F2), Color(0xFFF4EFEB), Color(0xFFF7F2EE)],
                ),
              ),
            ),
          ),
          Positioned(top: -90, left: -40, child: AmbientGlow(color: AppColors.brand.withValues(alpha: t.isDark ? 0.18 : 0.14), size: 260)),
          Positioned(top: 180, right: -70, child: AmbientGlow(color: AppColors.brandGlow.withValues(alpha: t.isDark ? 0.12 : 0.09), size: 240)),
          Positioned(bottom: 160, left: -30, child: AmbientGlow(color: const Color(0xFFFFC39E).withValues(alpha: t.isDark ? 0.06 : 0.10), size: 180)),
          SafeArea(
            bottom: false,
            child: IndexedStack(index: _index, children: _pages),
          ),
        ],
      ),
      bottomNavigationBar: _BottomNav(
        index: _index,
        onChanged: (i) => setState(() => _index = i),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;
  const _BottomNav({required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final items = const [
      _NavSpec(Icons.spa_outlined, Icons.spa, 'Focus'),
      _NavSpec(Icons.favorite_border, Icons.favorite, 'Health'),
      _NavSpec(Icons.fitness_center_outlined, Icons.fitness_center, 'Exercise'),
      _NavSpec(Icons.person_outline, Icons.person, 'Me'),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: GlassBlurSurface(
        radius: 30,
        sigma: 18,
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
        tint: t.isDark ? Colors.white.withValues(alpha: 0.07) : Colors.white.withValues(alpha: 0.58),
        child: SafeArea(
          top: false,
          bottom: false,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _NavItem(
                    icon: items[i].icon,
                    activeIcon: items[i].activeIcon,
                    label: items[i].label,
                    active: i == index,
                    onTap: () => onChanged(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavSpec { final IconData icon; final IconData activeIcon; final String label; const _NavSpec(this.icon, this.activeIcon, this.label); }

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _NavItem({required this.icon, required this.activeIcon, required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final color = active ? AppColors.brand : t.textDim;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                gradient: active
                    ? LinearGradient(colors: [AppColors.brand.withValues(alpha: t.isDark ? 0.26 : 0.18), AppColors.brandGlow.withValues(alpha: t.isDark ? 0.16 : 0.10)])
                    : null,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: active ? AppColors.brand.withValues(alpha: 0.28) : Colors.transparent),
                boxShadow: active ? [BoxShadow(color: AppColors.brand.withValues(alpha: 0.18), blurRadius: 12)] : null,
              ),
              child: Icon(active ? activeIcon : icon, color: color, size: 24),
            ),
            const SizedBox(height: 4),
            Text(label, style: AppTheme.sans(fontSize: 12, fontWeight: active ? FontWeight.w700 : FontWeight.w500, color: color)),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: active ? 18 : 0,
              height: 2.5,
              decoration: BoxDecoration(color: AppColors.brand, borderRadius: BorderRadius.circular(2), boxShadow: [BoxShadow(color: AppColors.brand.withValues(alpha: 0.5), blurRadius: 6)]),
            ),
          ],
        ),
      ),
    );
  }
}


