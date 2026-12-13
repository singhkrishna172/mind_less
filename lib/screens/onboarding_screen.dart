import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/three_d_widgets.dart';
import '../widgets/heart_mascot.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onDone;
  const OnboardingScreen({super.key, required this.onDone});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _page = PageController();
  int _index = 0;
  bool _health = true;
  bool _notifications = true;
  bool _screenTime = false;

  final _pages = const [
    _OnbData(title: 'Welcome to\nMindless', body: 'A calm space to focus, move, and understand your wellbeing.', icon: Icons.spa_outlined),
    _OnbData(title: 'Focus with\nintention', body: 'Use gentle focus sessions and a 3D companion to stay present.', icon: Icons.timer_outlined),
    _OnbData(title: 'See your\nhealth clearly', body: 'Track activity, vitals, and progress in one beautiful place.', icon: Icons.favorite_border),
  ];

  @override
  void dispose() {
    _page.dispose();
    super.dispose();
  }

  void _next() {
    if (_index < 2) {
      _page.nextPage(duration: const Duration(milliseconds: 380), curve: Curves.easeInOutQuart);
    } else {
      setState(() => _index = 3);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return Scaffold(
      backgroundColor: t.bg,
      body: Stack(
        children: [
          Positioned(top: -60, right: -30, child: AmbientGlow(color: AppColors.brand.withValues(alpha: t.isDark ? 0.18 : 0.14), size: 240)),
          Positioned(bottom: 120, left: -40, child: AmbientGlow(color: AppColors.brandGlow.withValues(alpha: t.isDark ? 0.12 : 0.10), size: 220)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: _index == 3 ? _permissions(t) : _intro(t),
            ),
          ),
        ],
      ),
    );
  }

  Widget _intro(AppTokens t) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => setState(() => _index = 3),
            child: Text('Skip', style: AppTheme.sans(fontSize: 14, color: t.textMuted)),
          ),
        ),
        Expanded(
          child: PageView.builder(
            controller: _page,
            itemCount: _pages.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) {
              final d = _pages[i];
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (i == 1)
                    const HeartMascot3D(size: 200)
                  else
                    GlassContainer(
                      radius: 100,
                      padding: const EdgeInsets.all(0),
                      child: SizedBox(
                        width: 170,
                        height: 170,
                        child: Icon(d.icon, size: 72, color: AppColors.brand),
                      ),
                    ),
                  const SizedBox(height: 36),
                  Text(d.title, textAlign: TextAlign.center, style: AppTheme.serif(fontSize: 40, color: t.text, height: 1.1)),
                  const SizedBox(height: 16),
                  Text(d.body, textAlign: TextAlign.center, style: AppTheme.sans(fontSize: 16, color: t.textMuted, height: 1.5)),
                ],
              );
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_pages.length, (i) {
            final active = i == _index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: active ? 24 : 7,
              height: 7,
              decoration: BoxDecoration(color: active ? AppColors.brand : t.textDim.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(4)),
            );
          }),
        ),
        const SizedBox(height: 28),
        Raised3DButton(label: _index == 2 ? 'CONTINUE' : 'NEXT', onTap: _next, width: double.infinity, color: AppColors.brand),
      ],
    );
  }

  Widget _permissions(AppTokens t) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text('Permissions', style: AppTheme.serif(fontSize: 40, color: t.text)),
        const SizedBox(height: 10),
        Text('Enable what you need. You can change these anytime in Settings.', style: AppTheme.sans(fontSize: 15, color: t.textMuted, height: 1.5)),
        const SizedBox(height: 28),
        _permTile(t, Icons.favorite_border, 'Health data', 'Activity, sleep, and vitals for your dashboard.', _health, (v) => setState(() => _health = v)),
        const SizedBox(height: 12),
        _permTile(t, Icons.notifications_none, 'Notifications', 'Gentle reminders for focus and bedtime.', _notifications, (v) => setState(() => _notifications = v)),
        const SizedBox(height: 12),
        _permTile(t, Icons.hourglass_bottom, 'Screen time access', 'Used for Digital Wellbeing insights.', _screenTime, (v) => setState(() => _screenTime = v)),
        const Spacer(),
        Raised3DButton(label: 'GET STARTED', onTap: widget.onDone, width: double.infinity, color: AppColors.brand),
        const SizedBox(height: 10),
        Center(child: Text('No account required. Data stays on your device.', style: AppTheme.sans(fontSize: 12, color: t.textDim))),
      ],
    );
  }

  Widget _permTile(AppTokens t, IconData icon, String title, String body, bool value, ValueChanged<bool> onChanged) {
    return GlassContainer(
      radius: 20,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconBadge3D(icon: icon, color: AppColors.brand, size: 42, iconSize: 20),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: AppTheme.sans(fontSize: 15, fontWeight: FontWeight.w600, color: t.text)),
              const SizedBox(height: 3),
              Text(body, style: AppTheme.sans(fontSize: 12, color: t.textMuted, height: 1.35)),
            ]),
          ),
          Switch(value: value, onChanged: onChanged, activeTrackColor: AppColors.brand),
        ],
      ),
    );
  }
}

class _OnbData {
  final String title;
  final String body;
  final IconData icon;
  const _OnbData({required this.title, required this.body, required this.icon});
}
