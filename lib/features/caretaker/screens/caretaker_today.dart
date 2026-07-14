import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/custom_page_transition.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../../../core/widgets/pawlex_loading.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_state.dart';
import '../bloc/caretaker_bloc.dart';
import '../bloc/caretaker_event.dart';
import '../bloc/caretaker_state.dart';
import 'caretaker_active.dart';
import '../../../core/data/mock_db.dart';
import '../../../core/widgets/notifications_screen.dart';


class CaretakerToday extends StatefulWidget {
  const CaretakerToday({super.key});

  @override
  State<CaretakerToday> createState() => _CaretakerTodayState();
}

class _CaretakerTodayState extends State<CaretakerToday> {
  @override
  void initState() {
    super.initState();
    context.read<CaretakerBloc>().add(LoadCaretakerSchedule());
  }

  @override
  Widget build(BuildContext context) {
    // Read user name from AuthBloc state
    final authState = context.read<AuthBloc>().state;
    String userName = 'Jordan P.';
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
                  Avatar(label: userName.isNotEmpty ? userName[0] : 'J', kind: 'gold', size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tuesday, Jun 3', style: PawlexTheme.eyebrowLabel),
                        Text(
                          '4 visits today',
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

            // Main Body with BLoC State Builder
            Expanded(
              child: BlocBuilder<CaretakerBloc, CaretakerState>(
                builder: (context, state) {
                  if (state is CaretakerLoading) {
                    return const Center(
                      child: PawlexLoadingSpinner(label: 'Syncing schedule...'),
                    );
                  }

                  if (state is CaretakerError) {
                    return _buildErrorState(context, state.message);
                  }

                  if (state is CaretakerLoaded) {
                    final jobs = state.jobs;

                    return RefreshIndicator(
                      onRefresh: () async {
                        context.read<CaretakerBloc>().add(LoadCaretakerSchedule());
                      },
                      color: PawlexColors.brand,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 12),
                            // projected summary card
                            _buildProjectedSummary(),
                            const SizedBox(height: 24),

                            Text('SCHEDULE', style: PawlexTheme.eyebrowLabel),
                            const SizedBox(height: 10),

                            // Schedule Cards list
                            jobs.isEmpty
                                ? _buildEmptyState()
                                : Column(
                                    children: jobs.map((job) {
                                      bool isActive = job.status == 'progress';
                                      return Container(
                                        margin: const EdgeInsets.only(bottom: 12.0),
                                        padding: const EdgeInsets.all(14.0),
                                        decoration: BoxDecoration(
                                          color: PawlexColors.bgSurface,
                                          borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                                          border: Border.all(
                                            color: isActive ? PawlexColors.gold300 : PawlexColors.border,
                                            width: isActive ? 2.0 : 1.0,
                                          ),
                                          boxShadow: isActive ? PawlexTheme.shadowMD : PawlexTheme.shadowSM,
                                        ),
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                // Time Block
                                                SizedBox(
                                                  width: 52,
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        job.time,
                                                        style: PawlexTheme.displayFont.copyWith(
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w900,
                                                          color: PawlexColors.textStrong,
                                                          height: 1.1,
                                                        ),
                                                      ),
                                                      Text(
                                                        job.period,
                                                        style: PawlexTheme.sansFont.copyWith(
                                                          fontSize: 10,
                                                          fontWeight: FontWeight.w700,
                                                          color: PawlexColors.textMuted,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                // Divider Line
                                                Container(
                                                  width: 1.5,
                                                  height: 48,
                                                  color: PawlexColors.divider,
                                                  margin: const EdgeInsets.symmetric(horizontal: 10),
                                                ),
                                                // Right Column
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      // Row 1: Pet Photo, Name and Pay
                                                      Row(
                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                        children: [
                                                          PetPhoto(size: 38, radius: 10, url: job.imageUrl),
                                                          const SizedBox(width: 10),
                                                          Expanded(
                                                            child: Text(
                                                              job.petName,
                                                              style: PawlexTheme.displayFont.copyWith(
                                                                fontSize: 16,
                                                                fontWeight: FontWeight.w800,
                                                                color: PawlexColors.textStrong,
                                                              ),
                                                            ),
                                                          ),
                                                          const SizedBox(width: 8),
                                                          Text(
                                                            job.pay,
                                                            style: PawlexTheme.monoFont.copyWith(
                                                              fontSize: 16,
                                                              fontWeight: FontWeight.w900,
                                                              color: PawlexColors.textStrong,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(height: 6),
                                                      // Row 2: Details & Status Badge
                                                      Row(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          const SizedBox(width: 48), // Indent to align with the name
                                                          Expanded(
                                                            child: Wrap(
                                                              crossAxisAlignment: WrapCrossAlignment.center,
                                                              spacing: 8,
                                                              runSpacing: 4,
                                                              children: [
                                                                Text(
                                                                  job.details,
                                                                  style: PawlexTheme.sansFont.copyWith(
                                                                    fontSize: 12.5,
                                                                    color: PawlexColors.textSecondary,
                                                                  ),
                                                                ),
                                                                if (isActive)
                                                                  const StatusBadge(status: 'progress'),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            if (isActive) ...[
                                              const SizedBox(height: 12),
                                              ElevatedButton(
                                                onPressed: () {
                                                  Navigator.of(context).push(
                                                    CustomPageTransition(child: const CaretakerActive()),
                                                  );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: PawlexColors.accent,
                                                  foregroundColor: PawlexColors.textOnAccent,
                                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                                ),
                                                child: const Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(LucideIcons.arrowRight, size: 18, color: PawlexColors.textOnAccent),
                                                    SizedBox(width: 8),
                                                    Text('Resume session'),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectedSummary() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [PawlexColors.teal700, PawlexColors.teal900],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
        boxShadow: PawlexTheme.shadowMD,
      ),
      padding: const EdgeInsets.all(18.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PROJECTED TODAY',
                style: PawlexTheme.eyebrowLabel.copyWith(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '\$222',
                style: PawlexTheme.displayFont.copyWith(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: -1.0,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  const Icon(LucideIcons.clock, size: 14, color: Colors.white),
                  const SizedBox(width: 5),
                  Text(
                    '3h 05m',
                    style: PawlexTheme.sansFont.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(LucideIcons.footprints, size: 14, color: Colors.white70),
                  const SizedBox(width: 5),
                  Text(
                    '4.2 mi',
                    style: PawlexTheme.sansFont.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: PawlexColors.danger50,
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.alertTriangle, color: PawlexColors.danger700, size: 36),
            ),
            const SizedBox(height: 18),
            Text(
              'Failed to sync schedule',
              style: PawlexTheme.displayFont.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: PawlexColors.textStrong,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              error,
              textAlign: TextAlign.center,
              style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                context.read<CaretakerBloc>().add(LoadCaretakerSchedule());
              },
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40.0),
      child: Center(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: PawlexColors.warm100,
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.calendar, color: PawlexColors.textMuted, size: 36),
            ),
            const SizedBox(height: 18),
            Text(
              'No visits scheduled',
              style: PawlexTheme.displayFont.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: PawlexColors.textStrong,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Enjoy your day off! No jobs assigned today.',
              style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textMuted, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
