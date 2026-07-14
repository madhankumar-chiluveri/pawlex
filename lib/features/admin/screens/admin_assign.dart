import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../bloc/admin_bloc.dart';
import '../bloc/admin_event.dart';
import '../bloc/admin_state.dart';

class AdminAssign extends StatelessWidget {
  final bool embedded;
  final VoidCallback? onClose;

  const AdminAssign({
    super.key,
    this.embedded = false,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> caretakers = [
      {
        'n': 'Jordan P.',
        'r': 4.9,
        'dist': '0.8 mi',
        'free': 'Free now',
        'rate': 24,
        'busy': false,
        'kind': 'default'
      },
      {
        'n': 'Priya N.',
        'r': 4.8,
        'dist': '1.2 mi',
        'free': 'Free at 11:00',
        'rate': 22,
        'busy': false,
        'kind': 'gold'
      },
      {
        'n': 'Sam K.',
        'r': 4.7,
        'dist': '2.0 mi',
        'free': 'On a visit',
        'rate': 20,
        'busy': true,
        'kind': 'default'
      },
    ];

    return BlocBuilder<AdminBloc, AdminState>(
      builder: (context, state) {
        final selIndex = state.selectedCaretakerIndex;
        final dur = state.durationMinutes;

        // Dynamic price calculation
        double hourlyRate = (caretakers[selIndex]['rate'] as int).toDouble();
        double computedPrice = hourlyRate * (dur / 30.0);
        String selectedName = caretakers[selIndex]['n'] as String;
        String firstName = selectedName.split(' ')[0];

        // Computed Time Details
        String endTimeText;
        if (dur == 30) {
          endTimeText = '4:30 PM';
        } else if (dur == 45) {
          endTimeText = '4:45 PM';
        } else {
          endTimeText = '5:00 PM';
        }

        return Scaffold(
          backgroundColor: PawlexColors.bgApp,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(LucideIcons.chevronLeft, color: PawlexColors.textStrong),
              onPressed: () {
                if (embedded && onClose != null) {
                  onClose!();
                } else {
                  Navigator.of(context).pop();
                }
              },
            ),
            title: Column(
              children: [
                Text('OPEN REQUEST · #4827', style: PawlexTheme.eyebrowLabel),
                Text(
                  'Assign caretaker',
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
                child: StatusBadge(status: 'requested'),
              )
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Scrollable Options Section
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        // Request summary card
                        _buildRequestSummaryCard(),
                        const SizedBox(height: 24),

                        Text('AVAILABLE CARETAKERS', style: PawlexTheme.eyebrowLabel),
                        const SizedBox(height: 10),

                        // Caretakers List
                        Column(
                          children: List.generate(caretakers.length, (index) {
                            final c = caretakers[index];
                            final bool isBusy = c['busy'] as bool;
                            final bool isSelected = selIndex == index && !isBusy;

                            return GestureDetector(
                              onTap: isBusy
                                  ? null
                                  : () {
                                      context.read<AdminBloc>().add(AdminSelectCaretaker(index));
                                    },
                              child: Opacity(
                                opacity: isBusy ? 0.55 : 1.0,
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: PawlexColors.bgSurface,
                                    borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                                    border: Border.all(
                                      color: isSelected ? PawlexColors.brand : PawlexColors.border,
                                      width: isSelected ? 2.25 : 1.0,
                                    ),
                                    boxShadow: isSelected ? PawlexTheme.shadowSM : PawlexTheme.shadowXS,
                                  ),
                                  child: Row(
                                    children: [
                                      Avatar(
                                        label: c['n'][0] as String,
                                        kind: c['kind'] == 'gold' ? 'gold' : '',
                                        size: 44,
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  c['n'] as String,
                                                  style: PawlexTheme.displayFont.copyWith(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w800,
                                                    color: PawlexColors.textStrong,
                                                  ),
                                                ),
                                                const SizedBox(width: 6),
                                                const Icon(LucideIcons.star, size: 12, color: PawlexColors.accent),
                                                const SizedBox(width: 2),
                                                Text(
                                                  c['r'].toString(),
                                                  style: PawlexTheme.sansFont.copyWith(
                                                    fontSize: 12.5,
                                                    fontWeight: FontWeight.bold,
                                                    color: PawlexColors.textSecondary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              '${c['dist']} away · \$${c['rate']}/30m',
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
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: isBusy ? PawlexColors.warm100 : PawlexColors.success50,
                                              borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
                                            ),
                                            child: Text(
                                              c['free'] as String,
                                              style: PawlexTheme.sansFont.copyWith(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                color: isBusy ? PawlexColors.textSecondary : PawlexColors.success700,
                                              ),
                                            ),
                                          ),
                                          if (isSelected) ...[
                                            const SizedBox(height: 6),
                                            Container(
                                              width: 22,
                                              height: 22,
                                              decoration: const BoxDecoration(
                                                color: PawlexColors.brand,
                                                shape: BoxShape.circle,
                                              ),
                                              alignment: Alignment.center,
                                              child: const Icon(LucideIcons.check, size: 13, color: Colors.white),
                                            ),
                                          ]
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 20),

                        // Duration Section
                        Text('DURATION', style: PawlexTheme.eyebrowLabel),
                        const SizedBox(height: 10),
                        _buildDurationSelector(context, dur),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),

                // Sticky Footer Drawer
                Container(
                  decoration: BoxDecoration(
                    color: PawlexColors.bgSurface,
                    border: const Border(top: BorderSide(color: PawlexColors.border, width: 1.5)),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF382A1C).withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, -4),
                      )
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('TOTAL PRICE', style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 10)),
                              Text(
                                '\$${computedPrice.toStringAsFixed(0)}',
                                style: PawlexTheme.displayFont.copyWith(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w900,
                                  color: PawlexColors.textStrong,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '$selectedName · $dur min',
                                style: PawlexTheme.sansFont.copyWith(
                                  fontSize: 12.5,
                                  color: PawlexColors.textSecondary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Today 4:00 PM – $endTimeText',
                                style: PawlexTheme.sansFont.copyWith(
                                  fontSize: 12.5,
                                  color: PawlexColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton(
                        onPressed: () {
                          // Dispatch the assign caretaker event
                          context.read<AdminBloc>().add(
                            AdminAssignCaretakerEvent(
                              'Coco',
                              selectedName,
                              dur,
                              '\$${computedPrice.toStringAsFixed(0)}',
                            ),
                          );

                          // Trigger feedback
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Assigned $selectedName to Coco'),
                              backgroundColor: PawlexColors.brand,
                            ),
                          );

                          if (embedded && onClose != null) {
                            onClose!();
                          } else {
                            Navigator.of(context).pop();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          minimumSize: const Size(double.infinity, 0),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(LucideIcons.userCheck, size: 19, color: Colors.white),
                            const SizedBox(width: 8),
                            Text('Assign & notify $firstName'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRequestSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: PawlexColors.bgSurface,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
        border: Border.all(color: PawlexColors.border, width: 1.0),
        boxShadow: PawlexTheme.shadowSM,
      ),
      child: Column(
        children: [
          Row(
            children: [
              const PetPhoto(
                size: 48,
                radius: 13,
                url: 'https://images.unsplash.com/photo-1534361960057-19889db9621e?auto=format&fit=crop&q=80&w=100',
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Coco · Walk',
                      style: PawlexTheme.displayFont.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: PawlexColors.textStrong,
                      ),
                    ),
                    Text(
                      'Client: Dan L. · Today 4:00 PM',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 12.5,
                        color: PawlexColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildTag('Dog · 12 kg', isTeal: true),
              const SizedBox(width: 6),
              _buildTag('Pulls on leash', isWarning: true),
              const SizedBox(width: 6),
              _buildTag('Quiet streets'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTag(String text, {bool isTeal = false, bool isWarning = false}) {
    Color bg = PawlexColors.warm100;
    Color fg = PawlexColors.textSecondary;
    Color? dotColor;

    if (isTeal) {
      bg = PawlexColors.teal50;
      fg = PawlexColors.teal700;
      dotColor = PawlexColors.teal600;
    } else if (isWarning) {
      bg = PawlexColors.warning50;
      fg = PawlexColors.warning700;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
        border: Border.all(
          color: isTeal
              ? PawlexColors.teal200
              : (isWarning ? PawlexColors.warning100 : PawlexColors.border),
          width: 1.0,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dotColor != null) ...[
            Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
          ],
          Text(
            text,
            style: PawlexTheme.sansFont.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDurationSelector(BuildContext context, int currentDuration) {
    final List<int> durations = [30, 45, 60];

    return Container(
      decoration: BoxDecoration(
        color: PawlexColors.bgSurface2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: PawlexColors.border, width: 1.0),
      ),
      padding: const EdgeInsets.all(3.0),
      child: Row(
        children: durations.map((d) {
          bool isSelected = currentDuration == d;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                context.read<AdminBloc>().add(AdminSetDuration(d));
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? PawlexColors.bgSurface : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: isSelected ? PawlexTheme.shadowXS : null,
                ),
                child: Text(
                  '$d min',
                  style: PawlexTheme.displayFont.copyWith(
                    fontSize: 13.5,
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
}
