import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../../../core/widgets/pawlex_feedback.dart';
import '../../../core/data/mock_db.dart';
import '../models/admin_models.dart';


class AdminTeam extends StatefulWidget {
  const AdminTeam({super.key});

  @override
  State<AdminTeam> createState() => _AdminTeamState();
}

class _AdminTeamState extends State<AdminTeam> {
  @override
  Widget build(BuildContext context) {
    final caretakers = MockDb.adminCaretakers;

    return Container(
      color: PawlexColors.bgApp,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Roster Assignment', style: PawlexTheme.eyebrowLabel),
                  Text(
                    'Caretakers roster',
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

            // Caretakers list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                itemCount: caretakers.length,
                itemBuilder: (context, index) {
                  final c = caretakers[index];
                  final isBusy = c.isBusy;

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
                            Avatar(
                              label: c.name[0],
                              kind: c.avatarKind == 'gold' ? 'gold' : '',
                              size: 48,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        c.name,
                                        style: PawlexTheme.displayFont.copyWith(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.bold,
                                          color: PawlexColors.textStrong,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      const Icon(LucideIcons.star, size: 12, color: PawlexColors.accent),
                                      const SizedBox(width: 2),
                                      Text(
                                        c.rating.toString(),
                                        style: PawlexTheme.sansFont.copyWith(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: PawlexColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '${c.distance} away · \$${c.rate}/30m',
                                    style: PawlexTheme.sansFont.copyWith(
                                      fontSize: 12.5,
                                      color: PawlexColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: isBusy ? PawlexColors.danger50 : PawlexColors.success50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                isBusy ? 'Busy' : 'Active',
                                style: PawlexTheme.sansFont.copyWith(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.bold,
                                  color: isBusy ? PawlexColors.danger700 : PawlexColors.success700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24, color: PawlexColors.divider),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Caretaker Sandbox Status',
                              style: PawlexTheme.sansFont.copyWith(
                                fontSize: 12,
                                color: PawlexColors.textMuted,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  isBusy ? 'Busy/On duty' : 'Free/Available',
                                  style: PawlexTheme.sansFont.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: PawlexColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Switch(
                                  value: !isBusy,
                                  activeColor: PawlexColors.brand,
                                  onChanged: (val) {
                                    setState(() {
                                      // Mutate in MockDb
                                      MockDb.adminCaretakers[index] = CaretakerCandidate(
                                        name: c.name,
                                        rating: c.rating,
                                        distance: c.distance,
                                        freeStatus: val ? 'Free now' : 'On a visit',
                                        rate: c.rate,
                                        isBusy: !val,
                                        avatarKind: c.avatarKind,
                                      );
                                    });
                                    PawlexFeedback.showToast(
                                      context,
                                      '${c.name} is now ${val ? 'available' : 'busy'}.',
                                      type: 'info',
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
