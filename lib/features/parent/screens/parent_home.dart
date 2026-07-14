import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/chat_screen.dart';
import '../../../core/widgets/custom_page_transition.dart';
import '../../../core/widgets/pawlex_feedback.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_state.dart';
import 'parent_sitter_discovery.dart';
import 'parent_tracking.dart';
import '../../../core/data/mock_db.dart';
import '../../../core/widgets/notifications_screen.dart';


class ParentHome extends StatelessWidget {
  final VoidCallback onViewHistory;
  final VoidCallback onViewPets;
  final VoidCallback onBookVisit;

  const ParentHome({
    super.key,
    required this.onViewHistory,
    required this.onViewPets,
    required this.onBookVisit,
  });

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    String userName = 'Maya R.';
    if (authState is AuthAuthenticated) {
      userName = authState.user.name;
    }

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
                  Avatar(label: userName.isNotEmpty ? userName[0] : 'M', size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Good morning', style: PawlexTheme.eyebrowLabel),
                        Text(
                          userName,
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
                      return PawlexIconAction(
                        icon: LucideIcons.bell,
                        label: 'Notifications',
                        hasBadge: hasUnread,
                        onPressed: () async {
                          await Navigator.of(context).push(
                            CustomPageTransition(
                              child: const NotificationsScreen(),
                              style: TransitionStyle.slideLeft,
                            ),
                          );
                          setStateBuilder(() {});
                        },
                      );
                    },
                  ),
                ],
              ),
            ),

            // Scrollable Body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    // Live walk card section
                    Text('HAPPENING NOW', style: PawlexTheme.eyebrowLabel),
                    const SizedBox(height: 8),
                    _buildLiveWalkCard(context),

                    const SizedBox(height: 20),
                    _buildCareActions(context),

                    const SizedBox(height: 24),
                    // My pets section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('MY PETS', style: PawlexTheme.eyebrowLabel),
                        TextButton(
                          onPressed: onViewPets,
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            minimumSize: const Size(44, 36),
                          ),
                          child: Text(
                            'See all',
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 13.0,
                              fontWeight: FontWeight.bold,
                              color: PawlexColors.brandText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _buildPetsRow(),

                    const SizedBox(height: 24),
                    // Upcoming section
                    Text('UPCOMING', style: PawlexTheme.eyebrowLabel),
                    const SizedBox(height: 8),
                    _buildUpcomingList(),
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

  Widget _buildLiveWalkCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PawlexColors.bgSurface,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusXL),
        boxShadow: PawlexTheme.shadowMD,
        border: Border.all(color: PawlexColors.border, width: 1.0),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Simulated Map
          Container(
            height: 132,
            color: PawlexColors.teal50.withOpacity(0.5),
            child: Stack(
              children: [
                const AnimatedMapRoute(progress: 0.55),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: PawlexColors.bgSurface,
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
                      boxShadow: PawlexTheme.shadowXS,
                    ),
                    child: Text(
                      'LIVE · 0.9 mi walked',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: PawlexColors.brandText,
                      ),
                    ),
                  ),
                ),
                // Start pin (Teal)
                Positioned(
                  bottom: sizePercent(0.18, 132),
                  left: sizePercent(0.14, 320),
                  child: _buildMapPin(LucideIcons.dog, PawlexColors.brand, Colors.white),
                ),
                // Destination pin (Gold)
                Positioned(
                  top: sizePercent(0.22, 132),
                  left: sizePercent(0.78, 320),
                  child: _buildMapPin(LucideIcons.flag, PawlexColors.accent, PawlexColors.warm950),
                ),
              ],
            ),
          ),
          // Info row
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Avatar(label: 'J', kind: 'gold', size: 40),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Jordan is walking Bella',
                            style: PawlexTheme.displayFont.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: PawlexColors.textStrong,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'Started 9:18 AM · 30 min walk',
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 12.5,
                              color: PawlexColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const StatusBadge(status: 'progress'),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            CustomPageTransition(child: const ParentTracking()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(LucideIcons.mapPin, size: 18, color: Colors.white),
                            SizedBox(width: 8),
                            Text('Track live'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    _buildIconButton(
                      context,
                      LucideIcons.messageCircle,
                      'Message Jordan',
                      () {
                        Navigator.of(context).push(
                          CustomPageTransition(
                            child: const ChatScreen(
                              contactName: 'Jordan P.',
                              subtitle: 'Walking Bella · live visit',
                              avatarKind: 'gold',
                            ),
                            style: TransitionStyle.slideLeft,
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 10),
                    _buildIconButton(
                      context,
                      LucideIcons.phone,
                      'Call Jordan',
                      () => PawlexFeedback.showToast(context, 'Preparing secure call...', type: 'info'),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCareActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(
            context,
            icon: LucideIcons.search,
            title: 'Find sitter',
            subtitle: 'Search by rating, rate, and availability',
            onTap: () {
              Navigator.of(context).push(
                CustomPageTransition(
                  child: ParentSitterDiscovery(onBook: onBookVisit),
                  style: TransitionStyle.slideLeft,
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionCard(
            context,
            icon: LucideIcons.calendarPlus,
            title: 'Book care',
            subtitle: 'Request visit, notes, billing, and tips',
            onTap: onBookVisit,
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard(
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

  double sizePercent(double percent, double total) {
    return total * percent;
  }

  Widget _buildMapPin(IconData icon, Color bg, Color fg) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        boxShadow: PawlexTheme.shadowXS,
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 13, color: fg),
    );
  }

  Widget _buildIconButton(BuildContext context, IconData icon, String label, VoidCallback onPressed) {
    return SizedBox(
      width: 46,
      height: 46,
      child: PawlexIconAction(
        icon: icon,
        label: label,
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildPetsRow() {
    final pets = [
      {'n': 'Bella', 'd': 'Golden Retriever', 't': 'Dog', 'url': 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&q=80&w=200'},
      {'n': 'Milo', 'd': 'Tabby cat · 2y', 't': 'Cat', 'url': 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&q=80&w=200'},
    ];

    return Row(
      children: pets.map((p) {
        bool isDog = p['t'] == 'Dog';
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(
              right: p['n'] == 'Bella' ? 12.0 : 0.0,
            ),
            padding: const EdgeInsets.all(14.0),
            decoration: BoxDecoration(
              color: PawlexColors.bgSurface,
              borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
              boxShadow: PawlexTheme.shadowSM,
              border: Border.all(color: PawlexColors.border, width: 1.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PetPhoto(size: 52, radius: 14, url: p['url']),
                const SizedBox(height: 10),
                Text(
                  p['n']!,
                  style: PawlexTheme.displayFont.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: PawlexColors.textStrong,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  p['d']!,
                  style: PawlexTheme.sansFont.copyWith(
                    fontSize: 12,
                    color: PawlexColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: isDog ? PawlexColors.teal50 : PawlexColors.warm100,
                    borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
                    border: Border.all(
                      color: isDog ? PawlexColors.teal200 : PawlexColors.border,
                      width: 1.0,
                    ),
                  ),
                  child: Text(
                    p['t']!,
                    style: PawlexTheme.sansFont.copyWith(
                      fontSize: 10.5,
                      fontWeight: FontWeight.bold,
                      color: isDog ? PawlexColors.teal700 : PawlexColors.textSecondary,
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildUpcomingList() {
    return Column(
      children: [
        // Card 1
        Container(
          padding: const EdgeInsets.all(14.0),
          decoration: BoxDecoration(
            color: PawlexColors.bgSurface,
            borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
            boxShadow: PawlexTheme.shadowSM,
            border: Border.all(color: PawlexColors.border, width: 1.0),
          ),
          child: Row(
            children: [
              // Date Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: PawlexColors.brandSubtle,
                  borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                ),
                child: Column(
                  children: [
                    Text(
                      '14',
                      style: PawlexTheme.displayFont.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: PawlexColors.brandText,
                        height: 1.0,
                      ),
                    ),
                    Text(
                      'JUN',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: PawlexColors.brandText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daycare · Milo',
                      style: PawlexTheme.displayFont.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: PawlexColors.textStrong,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '10:00 AM – 4:00 PM',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 12.5,
                        color: PawlexColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const StatusBadge(status: 'assigned'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Card 2
        Container(
          padding: const EdgeInsets.all(14.0),
          decoration: BoxDecoration(
            color: PawlexColors.bgSurface,
            borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
            boxShadow: PawlexTheme.shadowSM,
            border: Border.all(color: PawlexColors.border, width: 1.0),
          ),
          child: Row(
            children: [
              // Date Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: PawlexColors.warm100,
                  borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                ),
                child: Column(
                  children: [
                    Text(
                      '16',
                      style: PawlexTheme.displayFont.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: PawlexColors.warm700,
                        height: 1.0,
                      ),
                    ),
                    Text(
                      'JUN',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: PawlexColors.warm600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Evening walk · Bella',
                      style: PawlexTheme.displayFont.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: PawlexColors.textStrong,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '6:00 PM · Awaiting caretaker',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 12.5,
                        color: PawlexColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const StatusBadge(status: 'requested'),
            ],
          ),
        ),
      ],
    );
  }
}
