import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_feedback.dart';

import '../bloc/admin_bloc.dart';
import '../bloc/admin_event.dart';

class AdminAddVisit extends StatefulWidget {
  final VoidCallback onSaved;

  const AdminAddVisit({super.key, required this.onSaved});

  @override
  State<AdminAddVisit> createState() => _AdminAddVisitState();
}

class _AdminAddVisitState extends State<AdminAddVisit> {
  String _selectedClient = 'Maya R.';
  String _selectedPet = 'Bella';
  String _selectedService = 'Walk';
  int _selectedDuration = 30;

  final List<String> _clients = ['Maya R.', 'Dan L.', 'Eve T.', 'Marco S.'];
  final List<String> _pets = ['Bella', 'Milo', 'Coco', 'Rex', 'Pepper'];
  final List<String> _services = ['Walk', 'Daycare', 'Feeding'];

  String _calculatePrice() {
    if (_selectedService == 'Feeding') return '\$24';
    if (_selectedService == 'Daycare') return '\$78';
    
    // Walk price based on duration
    if (_selectedDuration == 45) return '\$48';
    if (_selectedDuration == 60) return '\$60';
    return '\$36';
  }

  @override
  Widget build(BuildContext context) {
    final computedPrice = _calculatePrice();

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
                  Text('Direct Booking Operations', style: PawlexTheme.eyebrowLabel),
                  Text(
                    'Add open visit',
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

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    // Client Selector
                    Text('SELECT CLIENT', style: PawlexTheme.eyebrowLabel),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: PawlexColors.bgSurface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: PawlexColors.border),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedClient,
                          isExpanded: true,
                          icon: const Icon(LucideIcons.chevronDown, color: PawlexColors.textMuted),
                          style: PawlexTheme.sansFont.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: PawlexColors.textStrong,
                          ),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                _selectedClient = val;
                                // Auto set logical pet based on client
                                if (val == 'Dan L.') _selectedPet = 'Coco';
                                if (val == 'Eve T.') _selectedPet = 'Rex';
                                if (val == 'Marco S.') _selectedPet = 'Pepper';
                                if (val == 'Maya R.') _selectedPet = 'Bella';
                              });
                            }
                          },
                          items: _clients.map((c) {
                            return DropdownMenuItem(
                              value: c,
                              child: Text(c),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Pet Selector
                    Text('SELECT PET', style: PawlexTheme.eyebrowLabel),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: PawlexColors.bgSurface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: PawlexColors.border),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedPet,
                          isExpanded: true,
                          icon: const Icon(LucideIcons.chevronDown, color: PawlexColors.textMuted),
                          style: PawlexTheme.sansFont.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: PawlexColors.textStrong,
                          ),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                _selectedPet = val;
                              });
                            }
                          },
                          items: _pets.map((p) {
                            return DropdownMenuItem(
                              value: p,
                              child: Text(p),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Service Selector
                    Text('SELECT SERVICE TYPE', style: PawlexTheme.eyebrowLabel),
                    const SizedBox(height: 8),
                    Row(
                      children: _services.map((s) {
                        final isSelected = _selectedService == s;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedService = s;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isSelected ? PawlexColors.brandSubtle : PawlexColors.bgSurface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected ? PawlexColors.brand : PawlexColors.border,
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Text(
                                s,
                                style: PawlexTheme.sansFont.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected ? PawlexColors.brandText : PawlexColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // Duration Selector if Walk
                    if (_selectedService == 'Walk') ...[
                      Text('WALK DURATION', style: PawlexTheme.eyebrowLabel),
                      const SizedBox(height: 8),
                      Row(
                        children: [30, 45, 60].map((d) {
                          final isSelected = _selectedDuration == d;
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
                                  color: isSelected ? PawlexColors.brandSubtle : PawlexColors.bgSurface,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: isSelected ? PawlexColors.brand : PawlexColors.border,
                                    width: isSelected ? 1.5 : 1,
                                  ),
                                ),
                                child: Text(
                                  '$d min',
                                  style: PawlexTheme.sansFont.copyWith(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected ? PawlexColors.brandText : PawlexColors.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Pricing breakdown card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: PawlexColors.bgSurface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: PawlexColors.border),
                        boxShadow: PawlexTheme.shadowSM,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('ESTIMATED payout', style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 10)),
                              const SizedBox(height: 2),
                              Text(
                                computedPrice,
                                style: PawlexTheme.displayFont.copyWith(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: PawlexColors.textStrong,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '$_selectedService${_selectedService == 'Walk' ? ' · $_selectedDuration min' : ''}',
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: PawlexColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Post Button
                    ElevatedButton(
                      onPressed: () {
                        final taskType = _selectedService == 'Walk'
                            ? 'Walk · $_selectedDuration min'
                            : _selectedService;
                        context.read<AdminBloc>().add(
                              AdminAddVisitEvent(_selectedPet, taskType, computedPrice),
                            );
                        PawlexFeedback.showToast(
                          context,
                          'Posted open request for $_selectedPet!',
                          type: 'success',
                        );
                        widget.onSaved();
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(LucideIcons.plusCircle, size: 18, color: Colors.white),
                          SizedBox(width: 8),
                          Text('Post Open Request'),
                        ],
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
}
