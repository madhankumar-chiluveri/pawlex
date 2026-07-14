import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/chat_screen.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../../../core/widgets/pawlex_feedback.dart';

class ParentTracking extends StatefulWidget {
  const ParentTracking({super.key});

  @override
  State<ParentTracking> createState() => _ParentTrackingState();
}

class _ParentTrackingState extends State<ParentTracking> {
  int _seconds = 1453; // Started at 24:13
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
    final timelineTasks = [
      {'t': 'Pick-up confirmed', 's': '9:18 AM', 'done': true},
      {'t': 'Walk started', 's': '9:20 AM', 'done': true},
      {'t': 'Water break', 's': '9:34 AM', 'done': true},
      {'t': 'Drop-off & treat', 's': 'Pending', 'done': false},
    ];

    return Scaffold(
      backgroundColor: PawlexColors.bgApp,
      body: Stack(
        children: [
          // Background content
          Column(
            children: [
              // Full-bleed map
              SizedBox(
                height: 360,
                child: Stack(
                  children: [
                    Container(
                      color: PawlexColors.teal50.withOpacity(0.4),
                      child: const AnimatedMapRoute(progress: 0.62),
                    ),
                    // Back button overlay
                    Positioned(
                      top: 48,
                      left: 18,
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: PawlexColors.bgSurface,
                            shape: BoxShape.circle,
                            boxShadow: PawlexTheme.shadowSM,
                            border: Border.all(color: PawlexColors.border, width: 1.0),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(LucideIcons.chevronLeft, color: PawlexColors.textStrong, size: 20),
                        ),
                      ),
                    ),
                    // Live location indicator overlay
                    Positioned(
                      top: 48,
                      right: 18,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: PawlexColors.bgSurface,
                          borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
                          boxShadow: PawlexTheme.shadowXS,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: PawlexColors.brandText,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'LIVE TRACKING · 4s ago',
                              style: PawlexTheme.sansFont.copyWith(
                                fontSize: 10.5,
                                fontWeight: FontWeight.bold,
                                color: PawlexColors.brandText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Walking dog indicator at current location (62% walked)
                    Positioned(
                      bottom: 132 * 0.46, // Simulated placement
                      left: 320 * 0.60,
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: PawlexColors.accent,
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0xFF382A1C),
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            )
                          ],
                          border: Border.all(color: Colors.white, width: 2.0),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(LucideIcons.dog, size: 16, color: PawlexColors.textOnAccent),
                      ),
                    ),
                  ],
                ),
              ),
              // Empty space where the bottom sheet sits
              const Expanded(child: SizedBox()),
            ],
          ),

          // Sliding Sheet (Draggable-style layout pinned to bottom)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            top: 310, // Overlaps map by 50px
            child: Container(
              decoration: BoxDecoration(
                color: PawlexColors.bgSurface,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: PawlexTheme.shadowLG,
                border: const Border(
                  top: BorderSide(color: PawlexColors.border, width: 1.0),
                ),
              ),
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle Bar
                    Center(
                      child: Container(
                        width: 38,
                        height: 4,
                        decoration: BoxDecoration(
                          color: PawlexColors.borderStrong,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    // Caretaker Info Row
                    Row(
                      children: [
                        const Avatar(label: 'J', kind: 'gold', size: 48),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Jordan P.',
                                style: PawlexTheme.displayFont.copyWith(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: PawlexColors.textStrong,
                                ),
                              ),
                              Row(
                                children: [
                                  const StarsRating(value: 5, size: 12),
                                  const SizedBox(width: 6),
                                  Text(
                                    '4.9 · walking Bella',
                                    style: PawlexTheme.sansFont.copyWith(
                                      fontSize: 12.5,
                                      color: PawlexColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const StatusBadge(status: 'progress'),
                      ],
                    ),

                    const SizedBox(height: 18),
                    // Metric Tiles Row
                    Row(
                      children: [
                        _buildMetricTile(
                          'ELAPSED',
                          _formatTimer(_seconds),
                          isTimer: true,
                        ),
                        const SizedBox(width: 8),
                        _buildMetricTile('DISTANCE', '0.9 mi'),
                        const SizedBox(width: 8),
                        _buildMetricTile('PACE', '18:04'),
                      ],
                    ),

                    const SizedBox(height: 24),
                    Text('VISIT TIMELINE', style: PawlexTheme.eyebrowLabel),
                    const SizedBox(height: 12),
                    // Timeline Tasks
                    _buildTimeline(timelineTasks),

                    const SizedBox(height: 24),
                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const ChatScreen(
                                    contactName: 'Jordan P.',
                                    subtitle: 'Walking Bella · live visit',
                                    avatarKind: 'gold',
                                  ),
                                ),
                              );
                            },
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(LucideIcons.messageCircle, size: 18, color: Colors.white),
                                SizedBox(width: 8),
                                Text('Message'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => PawlexFeedback.showToast(context, 'Preparing secure call...', type: 'info'),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(LucideIcons.phone, size: 18),
                                SizedBox(width: 8),
                                Text('Call'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricTile(String label, String value, {bool isTimer = false}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: PawlexColors.warm50,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: PawlexColors.border, width: 1.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 10)),
            const SizedBox(height: 2),
            Text(
              value,
              style: isTimer
                  ? PawlexTheme.monoFont.copyWith(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                      color: PawlexColors.textStrong,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    )
                  : PawlexTheme.displayFont.copyWith(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                      color: PawlexColors.textStrong,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline(List<Map<String, dynamic>> tasks) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: tasks.length,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final t = tasks[index];
        final bool done = t['done'] as bool;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Row(
            children: [
              // Checkbox indicator
              Container(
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
                  t['t'] as String,
                  style: PawlexTheme.sansFont.copyWith(
                    fontSize: 14.5,
                    fontWeight: done ? FontWeight.bold : FontWeight.w500,
                    color: done ? PawlexColors.textStrong : PawlexColors.textSecondary,
                  ),
                ),
              ),
              Text(
                t['s'] as String,
                style: PawlexTheme.sansFont.copyWith(
                  fontSize: 12,
                  color: PawlexColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
