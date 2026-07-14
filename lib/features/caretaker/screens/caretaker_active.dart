import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_feedback.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../bloc/caretaker_bloc.dart';
import '../bloc/caretaker_event.dart';
import '../bloc/caretaker_state.dart';

class CaretakerActive extends StatefulWidget {
  const CaretakerActive({super.key});

  @override
  State<CaretakerActive> createState() => _CaretakerActiveState();
}

class _CaretakerActiveState extends State<CaretakerActive> {
  int _seconds = 1453; // Start elapsed at 24:13
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _seconds++;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTimer(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PawlexColors.bgApp,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft, color: PawlexColors.textStrong),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        title: Column(
          children: [
            Text('ACTIVE SESSION', style: PawlexTheme.eyebrowLabel),
            Text(
              'Walking Bella',
              style: PawlexTheme.displayFont.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: PawlexColors.textStrong,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: StatusBadge(status: 'progress'),
          )
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<CaretakerBloc, CaretakerState>(
          builder: (context, state) {
            if (state is! CaretakerLoaded) {
              return const Center(
                child: CircularProgressIndicator(color: PawlexColors.brand),
              );
            }
            final tasks = state.tasks;
            int doneCount = tasks.where((t) => t.isDone).length;
            double progressPercent = math.min(1.0, _seconds / 1800.0); // 30 min target (1800s)

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  // Timer Hero Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 22.0, horizontal: 16.0),
                    decoration: BoxDecoration(
                      color: PawlexColors.accentSubtle,
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                      border: Border.all(color: PawlexColors.accent.withOpacity(0.3), width: 1.5),
                      boxShadow: PawlexTheme.shadowSM,
                    ),
                    child: Column(
                      children: [
                        Text(
                          'ELAPSED TIME',
                          style: PawlexTheme.eyebrowLabel.copyWith(color: PawlexColors.accentText),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _formatTimer(_seconds),
                          style: PawlexTheme.monoFont.copyWith(
                            fontSize: 56,
                            fontWeight: FontWeight.w900,
                            height: 1.0,
                            color: PawlexColors.textStrong,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'of 30:00 scheduled · \$36.00',
                          style: PawlexTheme.sansFont.copyWith(
                            fontSize: 13,
                            color: PawlexColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Progress bar
                        Container(
                          height: 6,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: PawlexColors.warm200,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: progressPercent,
                            child: Container(
                              decoration: BoxDecoration(
                                color: PawlexColors.accent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  // Mini map card
                  Container(
                    height: 110,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                      border: Border.all(color: PawlexColors.border, width: 1.0),
                      boxShadow: PawlexTheme.shadowSM,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        const AnimatedMapRoute(progress: 0.60),
                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: PawlexColors.bgSurface,
                              borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
                              boxShadow: PawlexTheme.shadowXS,
                            ),
                            child: Text(
                              'Sharing live location',
                              style: PawlexTheme.sansFont.copyWith(
                                fontSize: 10.5,
                                fontWeight: FontWeight.bold,
                                color: PawlexColors.brandText,
                              ),
                            ),
                          ),
                        ),
                        // Live navigation cursor pin on map
                        Positioned(
                          bottom: 110 * 0.48,
                          left: 320 * 0.60,
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: PawlexColors.accent,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1.5),
                            ),
                            alignment: Alignment.center,
                            child: Transform.rotate(
                              angle: -math.pi / 4,
                              child: const Icon(LucideIcons.navigation, size: 11, color: PawlexColors.textOnAccent),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  Text('QUICK EVENT LOG', style: PawlexTheme.eyebrowLabel),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildEventButton(context, LucideIcons.droplets, 'Water'),
                      _buildEventButton(context, LucideIcons.utensils, 'Food'),
                      _buildEventButton(context, LucideIcons.pill, 'Medicine'),
                      _buildEventButton(context, LucideIcons.mapPin, 'Pee'),
                      _buildEventButton(context, LucideIcons.flag, 'Poop'),
                      _buildEventButton(context, LucideIcons.camera, 'Photo'),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Checklist header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('TASKS', style: PawlexTheme.eyebrowLabel),
                      Text(
                        '$doneCount/${tasks.length} done',
                        style: PawlexTheme.sansFont.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: PawlexColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Checklist Cards
                  Container(
                    decoration: BoxDecoration(
                      color: PawlexColors.bgSurface,
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                      border: Border.all(color: PawlexColors.border, width: 1.0),
                      boxShadow: PawlexTheme.shadowSM,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Column(
                      children: List.generate(tasks.length, (index) {
                        final t = tasks[index];
                        final bool done = t.isDone;
                        return Column(
                          children: [
                            InkWell(
                              onTap: () {
                                context.read<CaretakerBloc>().add(CaretakerToggleTask(index));
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12.0),
                                child: Row(
                                  children: [
                                    // Custom interactive Animated Checkbox
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 180),
                                      width: 22,
                                      height: 22,
                                      decoration: BoxDecoration(
                                        color: done ? PawlexColors.brand : Colors.transparent,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: done ? PawlexColors.brand : PawlexColors.borderStrong,
                                          width: done ? 0.0 : 1.5,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: done
                                          ? const Icon(LucideIcons.check, size: 14, color: Colors.white)
                                          : null,
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Text(
                                        t.title,
                                        style: PawlexTheme.sansFont.copyWith(
                                          fontSize: 14.5,
                                          fontWeight: done ? FontWeight.bold : FontWeight.w600,
                                          color: done ? PawlexColors.textMuted : PawlexColors.textStrong,
                                          decoration: done ? TextDecoration.lineThrough : null,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      done ? LucideIcons.checkSquare : LucideIcons.circle,
                                      size: 18,
                                      color: done ? PawlexColors.brand.withOpacity(0.5) : PawlexColors.borderStrong,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (index < tasks.length - 1)
                              const Divider(color: PawlexColors.divider, height: 1.0),
                          ],
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 24),
                  // Action triggers
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => PawlexFeedback.showToast(context, 'Photo update attached to visit.', type: 'success'),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(LucideIcons.camera, size: 18),
                              SizedBox(width: 8),
                              Text('Add photo'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(LucideIcons.flag, size: 18, color: Colors.white),
                              SizedBox(width: 8),
                              Text('End visit'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildEventButton(BuildContext context, IconData icon, String label) {
    return PawlexTapSurface(
      onTap: () => PawlexFeedback.showToast(context, '$label event logged.', type: 'success'),
      borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
      semanticLabel: 'Log $label',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: PawlexColors.bgSurface,
          borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
          border: Border.all(color: PawlexColors.border),
          boxShadow: PawlexTheme.shadowXS,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: PawlexColors.brandText),
            const SizedBox(width: 7),
            Text(
              label,
              style: PawlexTheme.sansFont.copyWith(
                fontSize: 12.5,
                fontWeight: FontWeight.w900,
                color: PawlexColors.textStrong,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
