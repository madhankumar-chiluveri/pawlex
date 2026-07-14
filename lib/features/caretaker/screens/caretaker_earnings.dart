import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import 'dart:math' as math;

class CaretakerEarnings extends StatefulWidget {
  const CaretakerEarnings({super.key});

  @override
  State<CaretakerEarnings> createState() => _CaretakerEarningsState();
}

class _CaretakerEarningsState extends State<CaretakerEarnings> with SingleTickerProviderStateMixin {
  late AnimationController _chartController;
  late Animation<double> _chartAnimation;

  final List<double> _weekEarnings = [60, 95, 48, 222, 130, 78, 0];
  final List<String> _days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  void initState() {
    super.initState();
    _chartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _chartAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _chartController, curve: Curves.easeOutBack),
    );
    _chartController.forward();
  }

  @override
  void dispose() {
    _chartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double maxEarning = _weekEarnings.reduce((curr, next) => curr > next ? curr : next);

    final recentPayouts = [
      {'who': 'Bella · Walk', 'sub': 'Maya R. · 30 min', 'pay': '+\$36'},
      {'who': 'Cooper · Walk', 'sub': 'Dan L. · 45 min', 'pay': '+\$48'},
      {'who': 'Luna · Sitting', 'sub': 'Eve T. · 2 hr', 'pay': '+\$60'},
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Earnings', style: PawlexTheme.eyebrowLabel),
                        Text(
                          'This week',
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
                      icon: const Icon(LucideIcons.download, size: 20, color: PawlexColors.text),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    // Earnings Analytics Card
                    _buildEarningsCard(maxEarning),
                    const SizedBox(height: 16),

                    // Metrics tiles
                    Row(
                      children: [
                        _buildStatTile('17', 'Visits'),
                        const SizedBox(width: 10),
                        _buildStatTile('14.5', 'Hours'),
                        const SizedBox(width: 10),
                        _buildStatTile('4.9', 'Rating'),
                      ],
                    ),
                    const SizedBox(height: 24),

                    Text('RECENT PAYOUTS', style: PawlexTheme.eyebrowLabel),
                    const SizedBox(height: 10),

                    // Recent payouts card list
                    Container(
                      decoration: BoxDecoration(
                        color: PawlexColors.bgSurface,
                        borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                        border: Border.all(color: PawlexColors.border, width: 1.0),
                        boxShadow: PawlexTheme.shadowSM,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        children: List.generate(recentPayouts.length, (index) {
                          final r = recentPayouts[index];
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12.0),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color: PawlexColors.success50,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      alignment: Alignment.center,
                                      child: const Icon(
                                        LucideIcons.checkSquare,
                                        color: PawlexColors.success700,
                                        size: 18,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            r['who']!,
                                            style: PawlexTheme.displayFont.copyWith(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                              color: PawlexColors.textStrong,
                                            ),
                                          ),
                                          Text(
                                            r['sub']!,
                                            style: PawlexTheme.sansFont.copyWith(
                                              fontSize: 12.5,
                                              color: PawlexColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      r['pay']!,
                                      style: PawlexTheme.monoFont.copyWith(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w900,
                                        color: PawlexColors.success700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (index < recentPayouts.length - 1)
                                const Divider(color: PawlexColors.divider, height: 1.0),
                            ],
                          );
                        }),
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

  Widget _buildEarningsCard(double maxEarning) {
    return Container(
      decoration: BoxDecoration(
        color: PawlexColors.bgSurface,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusXL),
        boxShadow: PawlexTheme.shadowMD,
        border: Border.all(color: PawlexColors.border, width: 1.0),
      ),
      padding: const EdgeInsets.all(18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TOTAL EARNED', style: PawlexTheme.eyebrowLabel),
                  const SizedBox(height: 2),
                  Text(
                    '\$633',
                    style: PawlexTheme.displayFont.copyWith(
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      color: PawlexColors.textStrong,
                      letterSpacing: -1.0,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: PawlexColors.success50,
                  borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
                ),
                child: Row(
                  children: [
                    const Icon(LucideIcons.trendingUp, size: 13, color: PawlexColors.success700),
                    const SizedBox(width: 4),
                    Text(
                      '+14%',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: PawlexColors.success700,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          // Animated Bar Chart
          AnimatedBuilder(
            animation: _chartAnimation,
            builder: (context, child) {
              return SizedBox(
                height: 90,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(_weekEarnings.length, (index) {
                    final double val = _weekEarnings[index];
                    // Thursday (index 3) is accent gold color, others are primary teal
                    final bool isToday = index == 3;
                    final double barHeight = maxEarning > 0 ? (val / maxEarning) * 72 : 4;

                    return Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: 22,
                            height: math.max(4.0, barHeight * _chartAnimation.value),
                            decoration: BoxDecoration(
                              color: isToday ? PawlexColors.accent : PawlexColors.teal500,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(6),
                                topRight: Radius.circular(6),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _days[index],
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: PawlexColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatTile(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        decoration: BoxDecoration(
          color: PawlexColors.bgSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PawlexColors.border, width: 1.0),
          boxShadow: PawlexTheme.shadowXS,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: PawlexTheme.displayFont.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: PawlexColors.textStrong,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label.toUpperCase(),
              style: PawlexTheme.eyebrowLabel.copyWith(
                fontSize: 9.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
