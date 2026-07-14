import 'package:flutter/material.dart';

enum TransitionStyle {
  fadeUp,
  slideLeft,
}

class CustomPageTransition<T> extends PageRouteBuilder<T> {
  final Widget child;
  final TransitionStyle style;

  CustomPageTransition({
    required this.child,
    this.style = TransitionStyle.fadeUp,
  }) : super(
          pageBuilder: (context, animation, secondaryAnimation) => child,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            if (style == TransitionStyle.slideLeft) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeOutCubic;

              var slideTween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

              return SlideTransition(
                position: animation.drive(slideTween),
                child: child,
              );
            } else {
              const begin = Offset(0.0, 0.05); // Subtle lift
              const end = Offset.zero;
              const curve = Curves.easeOutQuint;

              var slideTween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
              var fadeTween = Tween<double>(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));

              return SlideTransition(
                position: animation.drive(slideTween),
                child: FadeTransition(
                  opacity: animation.drive(fadeTween),
                  child: child,
                ),
              );
            }
          },
          transitionDuration: const Duration(milliseconds: 350),
          reverseTransitionDuration: const Duration(milliseconds: 250),
        );
}
