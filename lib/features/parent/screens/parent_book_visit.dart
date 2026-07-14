import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../../../core/widgets/pawlex_feedback.dart';
import '../bloc/parent_bloc.dart';
import '../bloc/parent_event.dart';
import '../bloc/parent_state.dart';
import '../models/parent_models.dart';

class ParentBookVisit extends StatefulWidget {
  final VoidCallback onBooked;

  const ParentBookVisit({super.key, required this.onBooked});

  @override
  State<ParentBookVisit> createState() => _ParentBookVisitState();
}

class _ParentBookVisitState extends State<ParentBookVisit> {
  int _currentStep = 0;
  Pet? _selectedPet;
  String _selectedService = 'Walk';
  int _selectedDuration = 30; // in minutes
  String _selectedDay = 'Today';
  String _selectedTime = '4:00 PM';
  String _selectedCaretaker = 'Best match';
  String _selectedPaymentMethod = 'Visa · 4242';
  int _selectedTip = 6;
  final TextEditingController _notesController = TextEditingController();

  final List<Map<String, dynamic>> _services = [
    {'name': 'Walk', 'desc': 'Active outdoor exercise', 'rate': 36, 'icon': LucideIcons.dog},
    {'name': 'Daycare', 'desc': 'Full day pet sitting', 'rate': 78, 'icon': LucideIcons.home},
    {'name': 'Feeding', 'desc': 'Fresh food and quick check', 'rate': 24, 'icon': LucideIcons.cupSoda},
  ];

  final List<String> _days = ['Today', 'Tomorrow', 'Jun 6', 'Jun 7'];
  final List<String> _times = ['9:00 AM', '11:30 AM', '2:00 PM', '4:00 PM', '6:00 PM'];
  final List<String> _caretakers = ['Best match', 'Jordan P.', 'Priya N.', 'Sam K.'];
  final List<String> _paymentMethods = ['Visa · 4242', 'Pawlex credits', 'Invoice monthly'];
  final List<int> _tipOptions = [0, 4, 6, 10];

  double _calculatePrice() {
    final s = _services.firstWhere((x) => x['name'] == _selectedService);
    double baseRate = (s['rate'] as int).toDouble();
    if (_selectedService == 'Walk') {
      // Scale by duration
      if (_selectedDuration == 45) baseRate = 48;
      if (_selectedDuration == 60) baseRate = 60;
    }
    return baseRate + _selectedTip;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: PawlexColors.bgApp,
      child: SafeArea(
        child: BlocBuilder<ParentBloc, ParentState>(
          builder: (context, state) {
            if (state is! ParentLoaded) {
              return const Center(child: CircularProgressIndicator(color: PawlexColors.brand));
            }
            final petsList = state.pets;
            if (petsList.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(LucideIcons.alertCircle, size: 48, color: PawlexColors.danger500),
                      const SizedBox(height: 12),
                      Text(
                        'Please add a pet first before booking a visit.',
                        textAlign: TextAlign.center,
                        style: PawlexTheme.sansFont.copyWith(fontSize: 15),
                      ),
                    ],
                  ),
                ),
              );
            }

            // Default select first pet if none selected
            _selectedPet ??= petsList.first;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Schedule Care', style: PawlexTheme.eyebrowLabel),
                      Text(
                        'Book a visit',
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

                // Stepper Indicator Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    children: List.generate(4, (index) {
                      final bool isActive = _currentStep >= index;
                      return Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: 4,
                          margin: EdgeInsets.only(right: index == 3 ? 0 : 6),
                          decoration: BoxDecoration(
                            color: isActive ? PawlexColors.brand : PawlexColors.warm200,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 16),

                // Active Step Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (child, animation) {
                        return SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0.08, 0.0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: FadeTransition(opacity: animation, child: child),
                        );
                      },
                      child: _buildStepContent(petsList),
                    ),
                  ),
                ),

                // Footer Actions
                Container(
                  decoration: BoxDecoration(
                    color: PawlexColors.bgSurface,
                    border: const Border(top: BorderSide(color: PawlexColors.border, width: 1.5)),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (_currentStep > 0)
                        OutlinedButton(
                          onPressed: () {
                            setState(() {
                              _currentStep--;
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                          ),
                          child: const Text('Back'),
                        )
                      else
                        const SizedBox.shrink(),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: _currentStep > 0 ? 12.0 : 0.0),
                          child: ElevatedButton(
                            onPressed: () {
                              if (_currentStep < 3) {
                                setState(() {
                                                                    _currentStep++;
                                });
                              } else {
                                // Finalize booking
                                final finalPrice = _calculatePrice();
                                final visit = ParentVisit(
                                  date: '$_selectedDay, $_selectedTime',
                                  caretakerName: _selectedCaretaker == 'Best match' ? '—' : _selectedCaretaker,
                                  taskType: '$_selectedService${_selectedService == 'Walk' ? ' · $_selectedDuration min' : ''}',
                                  petName: _selectedPet!.name,
                                  price: '\$${finalPrice.toStringAsFixed(0)}',
                                  rating: 0,
                                  status: 'requested',
                                  avatarKind: 'default',
                                );
                                context.read<ParentBloc>().add(BookParentVisit(visit));
                                PawlexFeedback.showToast(context, 'Visit request created!', type: 'success');
                                widget.onBooked();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: Text(_currentStep == 3 ? 'Request & Hold' : 'Continue'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildStepContent(List<Pet> pets) {
    switch (_currentStep) {
      case 0:
        return Column(
          key: const ValueKey(0),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SELECT FAMILY MEMBER', style: PawlexTheme.eyebrowLabel),
            const SizedBox(height: 10),
            ...pets.map((pet) {
              final isSelected = _selectedPet?.name == pet.name;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedPet = pet;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: PawlexColors.bgSurface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? PawlexColors.brand : PawlexColors.border,
                      width: isSelected ? 2.2 : 1.0,
                    ),
                    boxShadow: PawlexTheme.shadowSM,
                  ),
                  child: Row(
                    children: [
                      PetPhoto(size: 48, radius: 12, url: pet.imageUrl),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          pet.name,
                          style: PawlexTheme.displayFont.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: PawlexColors.textStrong,
                          ),
                        ),
                      ),
                      if (isSelected)
                        const Icon(LucideIcons.checkCircle, color: PawlexColors.brand, size: 20),
                    ],
                  ),
                ),
              );
            }),
          ],
        );

      case 1:
        return Column(
          key: const ValueKey(1),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SELECT SERVICE TYPE', style: PawlexTheme.eyebrowLabel),
            const SizedBox(height: 10),
            ..._services.map((s) {
              final isSelected = _selectedService == s['name'];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedService = s['name'] as String;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PawlexColors.bgSurface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? PawlexColors.brand : PawlexColors.border,
                      width: isSelected ? 2.2 : 1.0,
                    ),
                    boxShadow: PawlexTheme.shadowSM,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isSelected ? PawlexColors.brandSubtle : PawlexColors.warm100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(s['icon'] as IconData, color: isSelected ? PawlexColors.brandText : PawlexColors.textMuted, size: 20),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s['name'] as String,
                              style: PawlexTheme.displayFont.copyWith(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800,
                                color: PawlexColors.textStrong,
                              ),
                            ),
                            Text(
                              s['desc'] as String,
                              style: PawlexTheme.sansFont.copyWith(fontSize: 12, color: PawlexColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '\$${s['rate']}${s['name'] == 'Walk' ? '+' : ''}',
                        style: PawlexTheme.displayFont.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: PawlexColors.brandText,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            if (_selectedService == 'Walk') ...[
              const SizedBox(height: 16),
              Text('WALK DURATION', style: PawlexTheme.eyebrowLabel),
              const SizedBox(height: 8),
              Row(
                children: [30, 45, 60].map((d) {
                  final isDur = _selectedDuration == d;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedDuration = d;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isDur ? PawlexColors.brandSubtle : PawlexColors.bgSurface,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: isDur ? PawlexColors.brand : PawlexColors.border, width: 1.5),
                        ),
                        child: Text(
                          '$d min',
                          style: PawlexTheme.displayFont.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isDur ? PawlexColors.brandText : PawlexColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ]
          ],
        );

      case 2:
        return Column(
          key: const ValueKey(2),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('PREFERRED CARETAKER', style: PawlexTheme.eyebrowLabel),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _caretakers.map((caretaker) {
                final isSelected = _selectedCaretaker == caretaker;
                return PawlexTapSurface(
                  onTap: () {
                    setState(() {
                      _selectedCaretaker = caretaker;
                    });
                  },
                  selected: isSelected,
                  borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                  semanticLabel: caretaker,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? PawlexColors.brandSubtle : PawlexColors.bgSurface,
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                      border: Border.all(
                        color: isSelected ? PawlexColors.brand : PawlexColors.border,
                        width: isSelected ? 1.6 : 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          caretaker == 'Best match' ? LucideIcons.sparkles : LucideIcons.userCheck,
                          size: 15,
                          color: isSelected ? PawlexColors.brandText : PawlexColors.textMuted,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          caretaker,
                          style: PawlexTheme.sansFont.copyWith(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: isSelected ? PawlexColors.brandText : PawlexColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Text('CHOOSE DATE', style: PawlexTheme.eyebrowLabel),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _days.map((day) {
                  final isSelected = _selectedDay == day;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDay = day;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? PawlexColors.brand : PawlexColors.bgSurface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isSelected ? PawlexColors.brand : PawlexColors.border, width: 1),
                        boxShadow: PawlexTheme.shadowXS,
                      ),
                      child: Text(
                        day,
                        style: PawlexTheme.displayFont.copyWith(
                          fontSize: 13.5,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : PawlexColors.textStrong,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            Text('CHOOSE START TIME', style: PawlexTheme.eyebrowLabel),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _times.map((t) {
                final isSelected = _selectedTime == t;
                return PawlexTapSurface(
                  onTap: () {
                    setState(() {
                      _selectedTime = t;
                    });
                  },
                  selected: isSelected,
                  borderRadius: BorderRadius.circular(10),
                  semanticLabel: t,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? PawlexColors.brandSubtle : PawlexColors.bgSurface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: isSelected ? PawlexColors.brand : PawlexColors.border, width: 1.5),
                    ),
                    child: Text(
                      t,
                      style: PawlexTheme.monoFont.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? PawlexColors.brandText : PawlexColors.textSecondary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        );

      case 3:
        final finalPrice = _calculatePrice();
        return Column(
          key: const ValueKey(3),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('CARETAKER INSTRUCTIONS', style: PawlexTheme.eyebrowLabel),
            const SizedBox(height: 8),
            TextField(
              controller: _notesController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'e.g. Leave keys under the mat, fill water bowl, watch out for leash pulling...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('PAYMENT HOLD', style: PawlexTheme.eyebrowLabel),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: PawlexColors.bgSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: PawlexColors.border),
                boxShadow: PawlexTheme.shadowSM,
              ),
              child: Column(
                children: [
                  ..._paymentMethods.map((method) {
                    final isSelected = _selectedPaymentMethod == method;
                    return PawlexTapSurface(
                      onTap: () {
                        setState(() {
                          _selectedPaymentMethod = method;
                        });
                      },
                      selected: isSelected,
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                      semanticLabel: method,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                        decoration: BoxDecoration(
                          color: isSelected ? PawlexColors.brandSubtle : PawlexColors.warm50,
                          borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                          border: Border.all(
                            color: isSelected ? PawlexColors.brand : PawlexColors.border,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              method.contains('Visa')
                                  ? LucideIcons.creditCard
                                  : method.contains('credits')
                                      ? LucideIcons.badgeDollarSign
                                      : LucideIcons.fileText,
                              size: 18,
                              color: isSelected ? PawlexColors.brandText : PawlexColors.textMuted,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                method,
                                style: PawlexTheme.sansFont.copyWith(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: isSelected ? PawlexColors.brandText : PawlexColors.textSecondary,
                                ),
                              ),
                            ),
                            if (isSelected) const Icon(LucideIcons.checkCircle2, size: 17, color: PawlexColors.brand),
                          ],
                        ),
                      ),
                    );
                  }),
                  const Divider(height: 18, color: PawlexColors.divider),
                  Row(
                    children: [
                      Text(
                        'Tip caretaker',
                        style: PawlexTheme.sansFont.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                          color: PawlexColors.textStrong,
                        ),
                      ),
                      const Spacer(),
                      Wrap(
                        spacing: 6,
                        children: _tipOptions.map((tip) {
                          final isSelected = _selectedTip == tip;
                          return ChoiceChip(
                            label: Text(tip == 0 ? 'No tip' : '\$$tip'),
                            selected: isSelected,
                            showCheckmark: false,
                            selectedColor: PawlexColors.brandSubtle,
                            backgroundColor: PawlexColors.warm100,
                            side: BorderSide(color: isSelected ? PawlexColors.brand : PawlexColors.border),
                            labelStyle: PawlexTheme.sansFont.copyWith(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w900,
                              color: isSelected ? PawlexColors.brandText : PawlexColors.textSecondary,
                            ),
                            onSelected: (_) {
                              setState(() {
                                _selectedTip = tip;
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('SUMMARY & BILLING', style: PawlexTheme.eyebrowLabel),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: PawlexColors.bgSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: PawlexColors.border),
                boxShadow: PawlexTheme.shadowSM,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Pet', style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textSecondary)),
                      Text(_selectedPet!.name, style: PawlexTheme.sansFont.copyWith(fontWeight: FontWeight.bold, color: PawlexColors.textStrong)),
                    ],
                  ),
                  const Divider(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Service', style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textSecondary)),
                      Text(
                        '$_selectedService${_selectedService == 'Walk' ? ' ($_selectedDuration min)' : ''}',
                        style: PawlexTheme.sansFont.copyWith(fontWeight: FontWeight.bold, color: PawlexColors.textStrong),
                      ),
                    ],
                  ),
                  const Divider(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Schedule', style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textSecondary)),
                      Text('$_selectedDay @ $_selectedTime', style: PawlexTheme.sansFont.copyWith(fontWeight: FontWeight.bold, color: PawlexColors.textStrong)),
                    ],
                  ),
                  const Divider(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Caretaker', style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textSecondary)),
                      Text(_selectedCaretaker, style: PawlexTheme.sansFont.copyWith(fontWeight: FontWeight.bold, color: PawlexColors.textStrong)),
                    ],
                  ),
                  const Divider(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Payment', style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textSecondary)),
                      Text(_selectedPaymentMethod, style: PawlexTheme.sansFont.copyWith(fontWeight: FontWeight.bold, color: PawlexColors.textStrong)),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'ESTIMATED TOTAL',
                        style: PawlexTheme.displayFont.copyWith(fontSize: 13, fontWeight: FontWeight.bold, color: PawlexColors.brandText),
                      ),
                      Text(
                        '\$${finalPrice.toStringAsFixed(0)}',
                        style: PawlexTheme.displayFont.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: PawlexColors.textStrong,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );

      default:
        return const SizedBox.shrink();
    }
  }
}
