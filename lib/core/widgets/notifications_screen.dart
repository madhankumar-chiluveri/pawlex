import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/pawlex_colors.dart';
import '../theme/pawlex_theme.dart';
import '../data/mock_db.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  void _markAllAsRead() {
    setState(() {
      for (var n in MockDb.notifications) {
        n['read'] = true;
      }
    });
  }

  void _clearAll() {
    setState(() {
      MockDb.notifications.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final notifications = MockDb.notifications;

    return Scaffold(
      backgroundColor: PawlexColors.bgApp,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft, color: PawlexColors.textStrong),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Notifications',
          style: PawlexTheme.displayFont.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: PawlexColors.textStrong,
          ),
        ),
        centerTitle: true,
        actions: [
          if (notifications.isNotEmpty)
            PopupMenuButton<String>(
              position: PopupMenuPosition.under,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                side: const BorderSide(color: PawlexColors.border, width: 1.5),
              ),
              color: PawlexColors.bgSurface,
              surfaceTintColor: Colors.transparent,
              elevation: 4,
              offset: const Offset(0, 8),
              onSelected: (val) {
                if (val == 'read') {
                  _markAllAsRead();
                } else if (val == 'clear') {
                  _clearAll();
                }
              },
              icon: const Icon(LucideIcons.moreVertical, color: PawlexColors.textStrong),
              itemBuilder: (context) => [
                PopupMenuItem<String>(
                  value: 'read',
                  height: 44,
                  child: Row(
                    children: [
                      const Icon(LucideIcons.checkSquare, size: 16, color: PawlexColors.brandText),
                      const SizedBox(width: 10),
                      Text(
                        'Mark all as read',
                        style: PawlexTheme.sansFont.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: PawlexColors.textStrong,
                        ),
                      ),
                    ],
                  ),
                ),
                const PopupMenuDivider(height: 1),
                PopupMenuItem<String>(
                  value: 'clear',
                  height: 44,
                  child: Row(
                    children: [
                      const Icon(LucideIcons.trash2, size: 16, color: PawlexColors.danger500),
                      const SizedBox(width: 10),
                      Text(
                        'Clear all',
                        style: PawlexTheme.sansFont.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: PawlexColors.danger500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: SafeArea(
        child: notifications.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        color: PawlexColors.bgSurface,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(LucideIcons.bellOff, size: 48, color: PawlexColors.textMuted),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No Notifications Yet',
                      style: PawlexTheme.displayFont.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: PawlexColors.textStrong,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Real-time status updates will appear here.',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 12.5,
                        color: PawlexColors.textMuted,
                      ),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final n = notifications[index];
                  final bool isRead = n['read'] as bool? ?? false;
                  final String type = n['type'] as String? ?? 'info';

                  Color bg;
                  Color iconColor;
                  IconData icon;

                  switch (type) {
                    case 'success':
                      bg = PawlexColors.success50;
                      iconColor = PawlexColors.success700;
                      icon = LucideIcons.checkCircle;
                      break;
                    case 'warning':
                      bg = PawlexColors.warning50;
                      iconColor = PawlexColors.warning700;
                      icon = LucideIcons.alertTriangle;
                      break;
                    case 'error':
                      bg = PawlexColors.danger50;
                      iconColor = PawlexColors.danger700;
                      icon = LucideIcons.info;
                      break;
                    case 'info':
                    default:
                      bg = PawlexColors.brandSubtle;
                      iconColor = PawlexColors.brandText;
                      icon = LucideIcons.bell;
                      break;
                  }

                  return Dismissible(
                    key: UniqueKey(),
                    direction: DismissDirection.endToStart,
                    onDismissed: (_) {
                      setState(() {
                        notifications.removeAt(index);
                      });
                    },
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      decoration: BoxDecoration(
                        color: PawlexColors.danger500,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(LucideIcons.trash2, color: Colors.white),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          n['read'] = true;
                        });
                      },
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: isRead ? 0.65 : 1.0,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: PawlexColors.bgSurface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isRead ? PawlexColors.border : PawlexColors.brand,
                              width: isRead ? 1.0 : 1.5,
                            ),
                            boxShadow: PawlexTheme.shadowSM,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: bg,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(icon, color: iconColor, size: 20),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          n['title'] as String? ?? 'Notification',
                                          style: PawlexTheme.displayFont.copyWith(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.bold,
                                            color: PawlexColors.textStrong,
                                          ),
                                        ),
                                        Text(
                                          n['time'] as String? ?? '',
                                          style: PawlexTheme.sansFont.copyWith(
                                            fontSize: 11,
                                            color: PawlexColors.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      n['body'] as String? ?? '',
                                      style: PawlexTheme.sansFont.copyWith(
                                        fontSize: 13,
                                        color: PawlexColors.textSecondary,
                                        height: 1.4,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
