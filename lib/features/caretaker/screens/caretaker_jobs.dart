import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../../../core/widgets/pawlex_feedback.dart';
import '../../../core/data/mock_db.dart';
import '../bloc/caretaker_bloc.dart';
import '../bloc/caretaker_event.dart';
import '../bloc/caretaker_state.dart';

class CaretakerJobs extends StatefulWidget {
  const CaretakerJobs({super.key});

  @override
  State<CaretakerJobs> createState() => _CaretakerJobsState();
}

class _CaretakerJobsState extends State<CaretakerJobs> {
  int _activeSubTab = 0; // 0: My Schedule, 1: Open Requests, 2: Availability
  bool _morningAvailable = true;
  bool _afternoonAvailable = true;
  bool _eveningAvailable = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: PawlexColors.bgApp,
      child: SafeArea(
        child: BlocBuilder<CaretakerBloc, CaretakerState>(
          builder: (context, state) {
            if (state is! CaretakerLoaded) {
              return const Center(child: CircularProgressIndicator(color: PawlexColors.brand));
            }

            final myJobs = state.jobs;
            // Get open requests from MockDb
            final openRequests = MockDb.visitsHistory
                .where((v) => v.status == 'requested')
                .toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Job Board', style: PawlexTheme.eyebrowLabel),
                      Text(
                        'Tasks & jobs',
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

                // Sub tabs selector
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: PawlexColors.bgSurface2,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: PawlexColors.border),
                    ),
                    padding: const EdgeInsets.all(3.0),
                    child: Row(
                      children: [
                        _buildSubTab('Schedule', 0, badge: myJobs.length),
                        _buildSubTab('Open', 1, badge: openRequests.length),
                        _buildSubTab('Availability', 2),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Tab Content
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    child: _activeSubTab == 0
                        ? _buildScheduleList(myJobs)
                        : _activeSubTab == 1
                            ? _buildOpenRequestsList(openRequests)
                            : _buildAvailabilityPanel(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSubTab(String label, int index, {int? badge}) {
    final selected = _activeSubTab == index;
    final text = badge == null ? label : '$label ($badge)';

    return Expanded(
      child: PawlexTapSurface(
        onTap: () {
          setState(() {
            _activeSubTab = index;
          });
        },
        selected: selected,
        borderRadius: BorderRadius.circular(10),
        semanticLabel: label,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? PawlexColors.bgSurface : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: selected ? PawlexTheme.shadowXS : null,
          ),
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: PawlexTheme.sansFont.copyWith(
              fontSize: 12.2,
              fontWeight: FontWeight.w900,
              color: selected ? PawlexColors.textStrong : PawlexColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvailabilityPanel() {
    return ListView(
      key: const ValueKey(2),
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: PawlexColors.bgSurface,
            borderRadius: BorderRadius.circular(PawlexTheme.radiusXL),
            border: Border.all(color: PawlexColors.border),
            boxShadow: PawlexTheme.shadowSM,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: PawlexColors.brandSubtle,
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusSM),
                    ),
                    child: const Icon(LucideIcons.calendarClock, color: PawlexColors.brandText, size: 19),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Weekly availability',
                          style: PawlexTheme.displayFont.copyWith(
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                            color: PawlexColors.textStrong,
                          ),
                        ),
                        Text(
                          'Controls dispatch matching and open request visibility.',
                          style: PawlexTheme.sansFont.copyWith(
                            fontSize: 12.5,
                            color: PawlexColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 24, color: PawlexColors.divider),
              _buildAvailabilitySwitch(
                'Morning',
                '7:00 AM - 11:00 AM',
                _morningAvailable,
                (val) => setState(() => _morningAvailable = val),
              ),
              _buildAvailabilitySwitch(
                'Afternoon',
                '11:00 AM - 4:00 PM',
                _afternoonAvailable,
                (val) => setState(() => _afternoonAvailable = val),
              ),
              _buildAvailabilitySwitch(
                'Evening',
                '4:00 PM - 8:00 PM',
                _eveningAvailable,
                (val) => setState(() => _eveningAvailable = val),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: PawlexColors.bgSurface,
            borderRadius: BorderRadius.circular(PawlexTheme.radiusXL),
            border: Border.all(color: PawlexColors.border),
            boxShadow: PawlexTheme.shadowSM,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('SERVICE PREFERENCES', style: PawlexTheme.eyebrowLabel),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  _AvailabilityChip(label: 'Walks', selected: true),
                  _AvailabilityChip(label: 'Feeding', selected: true),
                  _AvailabilityChip(label: 'Medication', selected: true),
                  _AvailabilityChip(label: 'Cats only', selected: false),
                  _AvailabilityChip(label: 'Large dogs', selected: true),
                ],
              ),
              const SizedBox(height: 18),
              Text('BLACKOUT DATES', style: PawlexTheme.eyebrowLabel),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: _buildBlackoutTile('Jun 8', 'Personal')),
                  const SizedBox(width: 10),
                  Expanded(child: _buildBlackoutTile('Jun 15', 'Training')),
                ],
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: () => PawlexFeedback.showToast(context, 'Blackout date picker opened.', type: 'info'),
                icon: const Icon(LucideIcons.plus, size: 17),
                label: const Text('Add blackout date'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAvailabilitySwitch(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: PawlexTheme.sansFont.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: PawlexColors.textStrong,
                  ),
                ),
                Text(
                  subtitle,
                  style: PawlexTheme.sansFont.copyWith(
                    fontSize: 12,
                    color: PawlexColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: PawlexColors.brand,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildBlackoutTile(String date, String reason) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: PawlexColors.warning50,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
        border: Border.all(color: PawlexColors.warning100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            date,
            style: PawlexTheme.displayFont.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: PawlexColors.textStrong,
            ),
          ),
          Text(
            reason,
            style: PawlexTheme.sansFont.copyWith(
              fontSize: 12,
              color: PawlexColors.warning700,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleList(List<dynamic> jobs) {
    if (jobs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(LucideIcons.calendar, size: 48, color: PawlexColors.textMuted),
            const SizedBox(height: 8),
            Text(
              'No jobs scheduled for today',
              style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      key: const ValueKey(0),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: jobs.length,
      itemBuilder: (context, index) {
        final job = jobs[index];
        final inProgress = job.status == 'progress';

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: PawlexColors.bgSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: inProgress ? PawlexColors.brand : PawlexColors.border,
              width: inProgress ? 2 : 1,
            ),
            boxShadow: PawlexTheme.shadowSM,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: inProgress ? PawlexColors.brandSubtle : PawlexColors.warm100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      job.time,
                      style: PawlexTheme.monoFont.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: inProgress ? PawlexColors.brandText : PawlexColors.textStrong,
                      ),
                    ),
                    Text(
                      job.period,
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: inProgress ? PawlexColors.brandText : PawlexColors.textMuted,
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
                      '${job.petName} · ${job.details.split(' · ').last}',
                      style: PawlexTheme.displayFont.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: PawlexColors.textStrong,
                      ),
                    ),
                    Text(
                      job.details.split(' · ').first,
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 12.5,
                        color: PawlexColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  StatusBadge(status: job.status),
                  const SizedBox(height: 4),
                  Text(
                    job.pay,
                    style: PawlexTheme.monoFont.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: PawlexColors.brandText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOpenRequestsList(List<dynamic> requests) {
    if (requests.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(LucideIcons.smile, size: 48, color: PawlexColors.textMuted),
            const SizedBox(height: 8),
            Text(
              'All caught up! No open requests.',
              style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      key: const ValueKey(1),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: requests.length,
      itemBuilder: (context, index) {
        final req = requests[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: PawlexColors.bgSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: PawlexColors.border),
            boxShadow: PawlexTheme.shadowSM,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(LucideIcons.footprints, color: PawlexColors.brand, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${req.petName} · ${req.taskType}',
                          style: PawlexTheme.displayFont.copyWith(
                            fontSize: 15.5,
                            fontWeight: FontWeight.bold,
                            color: PawlexColors.textStrong,
                          ),
                        ),
                        Text(
                          'Requested ${req.date}',
                          style: PawlexTheme.sansFont.copyWith(
                            fontSize: 12.5,
                            color: PawlexColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        req.price,
                        style: PawlexTheme.monoFont.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: PawlexColors.brandText,
                        ),
                      ),
                      Text(
                        'Payout',
                        style: PawlexTheme.sansFont.copyWith(
                          fontSize: 10,
                          color: PawlexColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      context.read<CaretakerBloc>().add(
                            CaretakerClaimJob(req.petName, req.taskType),
                          );
                      PawlexFeedback.showToast(
                        context,
                        'Claimed job for ${req.petName}!',
                        type: 'success',
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      minimumSize: Size.zero,
                    ),
                    child: const Text('Claim Job'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AvailabilityChip extends StatelessWidget {
  final String label;
  final bool selected;

  const _AvailabilityChip({
    required this.label,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? PawlexColors.brandSubtle : PawlexColors.warm100,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusSM),
        border: Border.all(color: selected ? PawlexColors.teal200 : PawlexColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            selected ? LucideIcons.checkCircle2 : LucideIcons.circle,
            size: 14,
            color: selected ? PawlexColors.brandText : PawlexColors.textMuted,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: PawlexTheme.sansFont.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: selected ? PawlexColors.brandText : PawlexColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
