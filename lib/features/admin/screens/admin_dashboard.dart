import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/custom_page_transition.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_state.dart';
import 'admin_assign.dart';
import 'admin_billing.dart';
import 'admin_live_map.dart';
import '../../../core/data/mock_db.dart';
import '../../../core/widgets/notifications_screen.dart';


class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    String userName = 'Admin';
    if (authState is AuthAuthenticated) {
      userName = authState.user.name;
    }

    final stats = [
      {
        'ic': LucideIcons.footprints,
        'bg': PawlexColors.brandSubtle,
        'c': PawlexColors.brandText,
        'v': '48',
        'k': 'Visits today',
        'd': '+12%',
        'isNew': false
      },
      {
        'ic': LucideIcons.wallet,
        'bg': PawlexColors.gold100,
        'c': PawlexColors.gold800,
        'v': '\$1,284',
        'k': 'Billed today',
        'd': '+8%',
        'isNew': false
      },
      {
        'ic': LucideIcons.briefcase,
        'bg': PawlexColors.success50,
        'c': PawlexColors.success700,
        'v': '12',
        'k': 'Active caretakers',
        'd': '',
        'isNew': false
      },
      {
        'ic': LucideIcons.hand,
        'bg': PawlexColors.info50,
        'c': PawlexColors.info700,
        'v': '5',
        'k': 'Open requests',
        'd': 'New',
        'isNew': true
      },
    ];

    final liveVisits = [
      {
        'pet': 'Bella',
        'who': 'Jordan P.',
        'task': 'Walk',
        's': 'progress',
        'meta': '24:13',
        'url': 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&q=80&w=100'
      },
      {
        'pet': 'Rex',
        'who': 'Sam K.',
        'task': 'Walk',
        's': 'progress',
        'meta': '08:40',
        'url': 'https://images.unsplash.com/photo-1537151608828-ea2b117b62e4?auto=format&fit=crop&q=80&w=100'
      },
      {
        'pet': 'Milo',
        'who': 'Priya N.',
        'task': 'Daycare',
        's': 'assigned',
        'meta': '11:30',
        'url': 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&q=80&w=100'
      },
      {
        'pet': 'Coco',
        'who': '—',
        'task': 'Walk',
        's': 'requested',
        'meta': 'Needs caretaker',
        'url': 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&q=80&w=100'
      },
    ];

    return Container(
      color: PawlexColors.bgApp,
      child: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Row(
                children: [
                  Avatar(label: userName.isNotEmpty ? userName[0] : 'A', kind: 'ink', size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Operations · Downtown', style: PawlexTheme.eyebrowLabel),
                        Text(
                          'Dashboard',
                          style: PawlexTheme.sansFont.copyWith(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: PawlexColors.textStrong,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  StatefulBuilder(
                    builder: (context, setStateBuilder) {
                      final hasUnread = MockDb.notifications.any((n) => n['read'] == false);
                      return GestureDetector(
                        onTap: () async {
                          await Navigator.of(context).push(
                            CustomPageTransition(
                              child: const NotificationsScreen(),
                              style: TransitionStyle.slideLeft,
                            ),
                          );
                          setStateBuilder(() {});
                        },
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: PawlexColors.bgSurface,
                            borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                            border: Border.all(color: PawlexColors.border, width: 1.0),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const Icon(LucideIcons.bell, size: 20, color: PawlexColors.text),
                              if (hasUnread)
                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: PawlexColors.danger500,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    // KPI stats grid
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.35,
                      ),
                      itemCount: stats.length,
                      itemBuilder: (context, index) {
                        final s = stats[index];
                        return Container(
                          padding: const EdgeInsets.all(14.0),
                          decoration: BoxDecoration(
                            color: PawlexColors.bgSurface,
                            borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                            border: Border.all(color: PawlexColors.border, width: 1.0),
                            boxShadow: PawlexTheme.shadowXS,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 34,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      color: s['bg'] as Color,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(s['ic'] as IconData, color: s['c'] as Color, size: 18),
                                  ),
                                  if ((s['d'] as String).isNotEmpty)
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: s['isNew'] == true ? PawlexColors.warning100 : PawlexColors.success50,
                                        borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
                                      ),
                                      child: Text(
                                        s['d'] as String,
                                        style: PawlexTheme.sansFont.copyWith(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.bold,
                                          color: s['isNew'] == true ? PawlexColors.warning700 : PawlexColors.success700,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                s['v'] as String,
                                style: PawlexTheme.displayFont.copyWith(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: PawlexColors.textStrong,
                                  height: 1.1,
                                ),
                              ),
                              Text(
                                (s['k'] as String).toUpperCase(),
                                style: PawlexTheme.eyebrowLabel.copyWith(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: _buildOpsAction(
                            context,
                            icon: LucideIcons.satellite,
                            title: 'Live map',
                            subtitle: 'Track sitters, routes, and safety',
                            onTap: () {
                              Navigator.of(context).push(
                                CustomPageTransition(
                                  child: const AdminLiveMap(),
                                  style: TransitionStyle.slideLeft,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildOpsAction(
                            context,
                            icon: LucideIcons.fileText,
                            title: 'Billing',
                            subtitle: 'Rates, invoices, and payroll',
                            onTap: () {
                              Navigator.of(context).push(
                                CustomPageTransition(
                                  child: const AdminBilling(),
                                  style: TransitionStyle.slideLeft,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                    // Live Section header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('LIVE & UPCOMING VISITS', style: PawlexTheme.eyebrowLabel),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              CustomPageTransition(
                                child: const AdminLiveMap(),
                                style: TransitionStyle.slideLeft,
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                          child: Text(
                            'View all',
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: PawlexColors.brandText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Live visits ledger card
                    Container(
                      decoration: BoxDecoration(
                        color: PawlexColors.bgSurface,
                        borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                        border: Border.all(color: PawlexColors.border, width: 1.0),
                        boxShadow: PawlexTheme.shadowSM,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        children: List.generate(liveVisits.length, (index) {
                          final l = liveVisits[index];
                          final isUnassigned = l['who'] == '—';

                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12.0),
                                child: Row(
                                  children: [
                                    PetPhoto(size: 40, radius: 11, url: l['url']),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${l['pet']} · ${l['task']}',
                                            style: PawlexTheme.displayFont.copyWith(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                              color: PawlexColors.textStrong,
                                            ),
                                          ),
                                          Text(
                                            isUnassigned ? 'Unassigned' : l['who']!,
                                            style: PawlexTheme.sansFont.copyWith(
                                              fontSize: 13,
                                              color: isUnassigned ? PawlexColors.textMuted : PawlexColors.textSecondary,
                                              fontWeight: isUnassigned ? FontWeight.bold : FontWeight.normal,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        StatusBadge(status: l['s']!),
                                        const SizedBox(height: 4),
                                        Text(
                                          l['meta']!,
                                          style: PawlexTheme.monoFont.copyWith(
                                            fontSize: 11.5,
                                            color: PawlexColors.textMuted,
                                            fontFeatures: const [FontFeature.tabularFigures()],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              if (index < liveVisits.length - 1)
                                const Divider(color: PawlexColors.divider, height: 1.0),
                            ],
                          );
                        }),
                      ),
                    ),

                    const SizedBox(height: 20),
                    // Action Assign button
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          CustomPageTransition(child: const AdminAssign()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        minimumSize: const Size(double.infinity, 0),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(LucideIcons.userCheck, size: 18, color: Colors.white),
                          SizedBox(width: 8),
                          Text('Assign open requests (5)'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpsAction(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return PawlexTapSurface(
      onTap: onTap,
      borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
      semanticLabel: title,
      child: Container(
        constraints: const BoxConstraints(minHeight: 118),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: PawlexColors.bgSurface,
          borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
          border: Border.all(color: PawlexColors.border),
          boxShadow: PawlexTheme.shadowSM,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: PawlexColors.brandSubtle,
                borderRadius: BorderRadius.circular(PawlexTheme.radiusSM),
              ),
              child: Icon(icon, size: 19, color: PawlexColors.brandText),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PawlexTheme.displayFont.copyWith(
                fontSize: 15.5,
                fontWeight: FontWeight.w900,
                color: PawlexColors.textStrong,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: PawlexTheme.sansFont.copyWith(
                fontSize: 11.5,
                height: 1.25,
                color: PawlexColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
