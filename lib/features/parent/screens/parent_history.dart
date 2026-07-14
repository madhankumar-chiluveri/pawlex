import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../../../core/widgets/pawlex_loading.dart';
import '../bloc/parent_bloc.dart';
import '../bloc/parent_event.dart';
import '../bloc/parent_state.dart';

class ParentHistory extends StatefulWidget {
  const ParentHistory({super.key});

  @override
  State<ParentHistory> createState() => _ParentHistoryState();
}

class _ParentHistoryState extends State<ParentHistory> {
  @override
  void initState() {
    super.initState();
    // Dispatch loading event on start
    context.read<ParentBloc>().add(LoadParentHistory());
  }

  @override
  Widget build(BuildContext context) {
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Care history', style: PawlexTheme.eyebrowLabel),
                        Text(
                          'All visits',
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
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: PawlexColors.bgSurface,
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                      border: Border.all(color: PawlexColors.border, width: 1.0),
                    ),
                    child: IconButton(
                      icon: const Icon(LucideIcons.sliders, size: 20, color: PawlexColors.text),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),

            // Main Content Area with BLoC State Builder
            Expanded(
              child: BlocBuilder<ParentBloc, ParentState>(
                builder: (context, state) {
                  if (state is ParentLoading) {
                    return const Center(
                      child: PawlexLoadingSpinner(label: 'Syncing history...'),
                    );
                  }

                  if (state is ParentError) {
                    return _buildErrorState(context, state.message);
                  }

                  if (state is ParentLoaded) {
                    final visits = state.allVisits;
                    final filteredVisits = visits.where((v) {
                      if (state.selectedFilter == 'All') return true;
                      return v.petName == state.selectedFilter;
                    }).toList();

                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        children: [
                          const SizedBox(height: 12),
                          // Summary cards row
                          Row(
                            children: [
                              _buildSummaryCard('This month', '${visits.length} visits'),
                              const SizedBox(width: 12),
                              _buildSummaryCard('Total spent', '\$642'),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Segmented Filter Control
                          _buildSegmentedFilter(context, state.selectedFilter),
                          const SizedBox(height: 16),

                          // History Card Container
                          Container(
                            decoration: BoxDecoration(
                              color: PawlexColors.bgSurface,
                              borderRadius: BorderRadius.circular(PawlexTheme.radiusXL),
                              boxShadow: PawlexTheme.shadowSM,
                              border: Border.all(color: PawlexColors.border, width: 1.0),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            child: filteredVisits.isEmpty
                                ? _buildEmptyState(state.selectedFilter)
                                : Column(
                                    children: List.generate(filteredVisits.length, (index) {
                                      final r = filteredVisits[index];
                                      final isCancelled = r.status == 'cancelled';
                                      return Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 12.0),
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Avatar(
                                                  label: r.caretakerName[0],
                                                  kind: r.avatarKind == 'gold' ? 'gold' : '',
                                                  size: 40,
                                                ),
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        r.caretakerName,
                                                        style: PawlexTheme.displayFont.copyWith(
                                                          fontSize: 15,
                                                          fontWeight: FontWeight.w800,
                                                          color: PawlexColors.textStrong,
                                                        ),
                                                      ),
                                                      Text(
                                                        '${r.taskType} · ${r.petName}',
                                                        style: PawlexTheme.sansFont.copyWith(
                                                          fontSize: 13,
                                                          color: PawlexColors.textSecondary,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 4),
                                                      !isCancelled
                                                          ? StarsRating(value: r.rating.toDouble(), size: 12)
                                                          : const StatusBadge(status: 'cancelled'),
                                                    ],
                                                  ),
                                                ),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      r.price,
                                                      style: PawlexTheme.monoFont.copyWith(
                                                        fontSize: 15,
                                                        fontWeight: FontWeight.w800,
                                                        color: isCancelled ? PawlexColors.textMuted : PawlexColors.textStrong,
                                                        decoration: isCancelled ? TextDecoration.lineThrough : null,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 2),
                                                    Text(
                                                      r.date,
                                                      style: PawlexTheme.sansFont.copyWith(
                                                        fontSize: 11.5,
                                                        color: PawlexColors.textMuted,
                                                        fontWeight: FontWeight.w600,
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                          if (index < filteredVisits.length - 1)
                                            const Divider(color: PawlexColors.divider, height: 1.0),
                                        ],
                                      );
                                    }),
                                  ),
                          ),
                          const SizedBox(height: 24),
                        ],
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

  Widget _buildSummaryCard(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14.0),
        decoration: BoxDecoration(
          color: PawlexColors.bgSurface,
          borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
          boxShadow: PawlexTheme.shadowXS,
          border: Border.all(color: PawlexColors.border, width: 1.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label.toUpperCase(), style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 10)),
            const SizedBox(height: 4),
            Text(
              value,
              style: PawlexTheme.displayFont.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: PawlexColors.textStrong,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentedFilter(BuildContext context, String currentFilter) {
    final options = ['All', 'Bella', 'Milo'];
    return Container(
      decoration: BoxDecoration(
        color: PawlexColors.bgSurface2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: PawlexColors.border, width: 1.0),
      ),
      padding: const EdgeInsets.all(3.0),
      child: Row(
        children: options.map((opt) {
          bool isSelected = currentFilter == opt;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                context.read<ParentBloc>().add(ParentFilterHistory(opt));
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? PawlexColors.bgSurface : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: isSelected ? PawlexTheme.shadowXS : null,
                ),
                child: Text(
                  opt,
                  style: PawlexTheme.displayFont.copyWith(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                    color: isSelected ? PawlexColors.textStrong : PawlexColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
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
              decoration: BoxDecoration(
                color: PawlexColors.danger50,
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.alertTriangle, color: PawlexColors.danger700, size: 36),
            ),
            const SizedBox(height: 18),
            Text(
              'Failed to sync visits',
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
                context.read<ParentBloc>().add(LoadParentHistory());
              },
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(String filter) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16.0),
      child: Center(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: PawlexColors.warm100,
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.folderOpen, color: PawlexColors.textMuted, size: 36),
            ),
            const SizedBox(height: 18),
            Text(
              'No visits found',
              style: PawlexTheme.displayFont.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: PawlexColors.textStrong,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'No past history available for $filter.',
              style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textMuted, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
