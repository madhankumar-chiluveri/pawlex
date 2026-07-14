import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/pawlex_colors.dart';
import '../theme/pawlex_theme.dart';
import '../data/mock_db.dart';


class PawlexFeedback {
  /// Custom toast notification matching Pawlex's premium aesthetics
  static void showToast(
    BuildContext context,
    String message, {
    String type = 'success', // 'success', 'error', 'info'
  }) {
    Color bg;
    Color fg;
    Color border;
    IconData icon;

    switch (type) {
      case 'error':
        bg = PawlexColors.danger50;
        fg = PawlexColors.danger700;
        border = PawlexColors.danger100;
        icon = LucideIcons.alertTriangle;
        break;
      case 'info':
        bg = PawlexColors.warning50;
        fg = PawlexColors.warning700;
        border = PawlexColors.warning100;
        icon = LucideIcons.info;
        break;
      case 'success':
      default:
        bg = PawlexColors.success50;
        fg = PawlexColors.success700;
        border = PawlexColors.success100;
        icon = LucideIcons.checkCircle;
        break;
    }

    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 96,
        left: 20,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 300),
            tween: Tween(begin: 0.0, end: 1.0),
            curve: Curves.easeOutBack,
            builder: (context, value, child) {
              return Transform.scale(
                scale: 0.9 + (value * 0.1),
                child: Opacity(
                  opacity: value.clamp(0.0, 1.0),
                  child: child,
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                border: Border.all(color: border, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF382A1C).withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                children: [
                  Icon(icon, color: fg, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      message,
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: fg,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(entry);
    Future.delayed(const Duration(milliseconds: 2500), () {
      entry.remove();
    });
  }

  /// Mock sliding Push Notification banner dropping down from the top
  static void showPushNotification(
    BuildContext context,
    String title,
    String body, {
    VoidCallback? onTap,
  }) {
    // Dynamically insert notification into global MockDb notifications list
    MockDb.notifications.insert(0, {
      'title': title,
      'body': body,
      'type': 'info',
      'time': 'Just now',
      'read': false,
    });

    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) => Positioned(
        top: 50,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Dismissible(
            key: UniqueKey(),
            direction: DismissDirection.up,
            onDismissed: (_) => entry.remove(),
            child: TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 400),
              tween: Tween(begin: -100.0, end: 0.0),
              curve: Curves.easeOutQuint,
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, value),
                  child: child,
                );
              },
              child: GestureDetector(
                onTap: () {
                  entry.remove();
                  if (onTap != null) onTap();
                },
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PawlexColors.bgSurface,
                    borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                    border: Border.all(color: PawlexColors.borderStrong, width: 1.0),
                    boxShadow: PawlexTheme.shadowMD,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(
                          color: PawlexColors.brandSubtle,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(LucideIcons.bell, color: PawlexColors.brand, size: 20),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: PawlexTheme.displayFont.copyWith(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w900,
                                color: PawlexColors.textStrong,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              body,
                              style: PawlexTheme.sansFont.copyWith(
                                fontSize: 12.5,
                                color: PawlexColors.textSecondary,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(LucideIcons.chevronRight, color: PawlexColors.textMuted, size: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 4), () {
      if (entry.mounted) {
        entry.remove();
      }
    });
  }
}
