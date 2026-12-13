import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';
import 'screens/home_shell.dart';
import 'screens/onboarding_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
  runApp(const MindlessApp());
}

class MindlessApp extends StatefulWidget {
  const MindlessApp({super.key});
  @override
  State<MindlessApp> createState() => _MindlessAppState();
}

class _MindlessAppState extends State<MindlessApp> {
  final ThemeController _controller = ThemeController();
  bool _onboarded = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      controller: _controller,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'Mindless',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: _controller.mode,
            themeAnimationDuration: const Duration(milliseconds: 420),
            themeAnimationCurve: Curves.easeInOutQuart,
            builder: (context, child) {
              final t = AppTokens.of(context);
              final overlay = t.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark;
              return AnnotatedRegion<SystemUiOverlayStyle>(
                value: overlay.copyWith(statusBarColor: Colors.transparent, systemNavigationBarColor: t.nav, systemNavigationBarIconBrightness: t.isDark ? Brightness.light : Brightness.dark),
                child: child ?? const SizedBox.shrink(),
              );
            },
            home: _onboarded ? const HomeShell() : OnboardingScreen(onDone: () => setState(() => _onboarded = true)),
          );
        },
      ),
    );
  }
}
