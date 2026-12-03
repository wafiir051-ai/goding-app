import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/services/auth_service.dart';
import '../../core/theme/app_theme.dart';
import '../../routes/app_routes.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200));

  late final _launch = _curve(0, 0.55, Curves.easeOutBack);
  late final _ring = _curve(0.3, 0.8, Curves.easeOut);
  late final _title = _curve(0.5, 0.85, Curves.easeOutCubic);

  Animation<double> _curve(double begin, double end, Curve curve) => CurvedAnimation(
    parent: _controller,
    curve: Interval(begin, end, curve: curve),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.isAnimating || _controller.isCompleted) return;
    if (MediaQuery.disableAnimationsOf(context)) _controller.duration = const Duration(milliseconds: 1);
    _controller.forward().whenComplete(() async {
      await Future<void>.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;
      if (AuthService.to.isLoggedIn.value) {
        Get.offNamed(Routes.home);
      } else {
        Get.offNamed(Routes.login, arguments: Routes.home);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF0B0D12),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(
            dimension: 240,
            child: Stack(
              alignment: Alignment.center,
              children: [
                FadeTransition(
                  opacity: ReverseAnimation(_ring),
                  child: ScaleTransition(
                    scale: Tween(begin: 0.6, end: 1.3).animate(_ring),
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.cyan, width: 3),
                      ),
                    ),
                  ),
                ),
                SlideTransition(
                  position: Tween(begin: const Offset(-0.7, 0.9), end: Offset.zero).animate(_launch),
                  child: ScaleTransition(
                    scale: Tween(begin: 0.3, end: 1.0).animate(_launch),
                    child: ClipOval(child: Image.asset('assets/images/logo.png', width: 170, height: 170)),
                  ),
                ),
              ],
            ),
          ),
          FadeTransition(
            opacity: _title,
            child: SlideTransition(
              position: Tween(begin: const Offset(0, 0.5), end: Offset.zero).animate(_title),
              child: const Column(
                children: [
                  Text(
                    'Goding',
                    style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Solusi Digital Premium',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Text('untuk Bisnis Modern', style: TextStyle(color: AppTheme.cyan, fontSize: 16)),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
