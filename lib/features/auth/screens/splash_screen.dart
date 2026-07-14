import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();

    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        context.read<AuthBloc>().add(AuthCheckStatus());
      }
    });
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PawlexColors.bgApp,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Opacity(
              opacity: _opacityAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Brand Icon
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: PawlexColors.brandSubtle,
                        shape: BoxShape.circle,
                        boxShadow: PawlexTheme.shadowSM,
                      ),
                      child: Icon(
                        LucideIcons.footprints,
                        size: 64,
                        color: PawlexColors.brand,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Brand Title
                    Text(
                      'Pawlex',
                      style: PawlexTheme.displayFont.copyWith(
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        color: PawlexColors.brand,
                        letterSpacing: -0.03,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Brand Subtitle
                    Text(
                      'Premium Petcare Services',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: PawlexColors.textSecondary,
                        letterSpacing: 0.05,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
