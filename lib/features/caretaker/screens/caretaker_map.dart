import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../bloc/caretaker_bloc.dart';
import '../bloc/caretaker_state.dart';

class CaretakerMap extends StatefulWidget {
  const CaretakerMap({super.key});

  @override
  State<CaretakerMap> createState() => _CaretakerMapState();
}

class _CaretakerMapState extends State<CaretakerMap> {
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

            final tasks = state.tasks;
            int doneCount = tasks.where((t) => t.isDone).length;
            double progressPercent = tasks.isEmpty ? 0.0 : doneCount / tasks.length;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Live Session Tracking', style: PawlexTheme.eyebrowLabel),
                      Text(
                        'Visits map',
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

                // Map Section
                Expanded(
                  flex: 3,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: PawlexColors.border, width: 1.5),
                      boxShadow: PawlexTheme.shadowMD,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        AnimatedMapRoute(progress: progressPercent),
                        Positioned(
                          top: 16,
                          left: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: PawlexColors.bgSurface,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: PawlexTheme.shadowSM,
                            ),
                            child: Row(
                              children: [
                                const Icon(LucideIcons.radio, size: 14, color: PawlexColors.danger500),
                                const SizedBox(width: 6),
                                Text(
                                  'GPS Active · ${(progressPercent * 1.5).toStringAsFixed(1)} mi completed',
                                  style: PawlexTheme.sansFont.copyWith(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: PawlexColors.textStrong,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Milestones Timeline
                Expanded(
                  flex: 4,
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: PawlexColors.bgSurface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: PawlexColors.border),
                      boxShadow: PawlexTheme.shadowSM,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('ROUTE CHECKPOINTS', style: PawlexTheme.eyebrowLabel),
                            Text(
                              '${(progressPercent * 100).toInt()}% Done',
                              style: PawlexTheme.sansFont.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: PawlexColors.brandText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: ListView.builder(
                            itemCount: tasks.length,
                            itemBuilder: (context, index) {
                              final t = tasks[index];
                              final isLast = index == tasks.length - 1;
                              final done = t.isDone;

                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Bullet & Line
                                  Column(
                                    children: [
                                      AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        width: 18,
                                        height: 18,
                                        decoration: BoxDecoration(
                                          color: done ? PawlexColors.brand : Colors.transparent,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: done ? PawlexColors.brand : PawlexColors.borderStrong,
                                            width: done ? 0 : 2,
                                          ),
                                        ),
                                        alignment: Alignment.center,
                                        child: done
                                            ? const Icon(LucideIcons.check, size: 10, color: Colors.white)
                                            : null,
                                      ),
                                      if (!isLast)
                                        Container(
                                          width: 2.0,
                                          height: 38,
                                          color: done ? PawlexColors.brand : PawlexColors.border,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 1.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            t.title,
                                            style: PawlexTheme.sansFont.copyWith(
                                              fontSize: 13.5,
                                              fontWeight: done ? FontWeight.bold : FontWeight.w600,
                                              color: done ? PawlexColors.textStrong : PawlexColors.textSecondary,
                                              decoration: done ? TextDecoration.lineThrough : null,
                                            ),
                                          ),
                                          Text(
                                            done ? 'Passed checkpoint' : 'Awaiting checkpoint',
                                            style: PawlexTheme.sansFont.copyWith(
                                              fontSize: 11,
                                              color: PawlexColors.textMuted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            );
          },
        ),
      ),
    );
  }
}
