import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/custom_page_transition.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import 'parent_book_visit.dart';

class ParentSitterDiscovery extends StatefulWidget {
  final VoidCallback? onBook;

  const ParentSitterDiscovery({
    super.key,
    this.onBook,
  });

  @override
  State<ParentSitterDiscovery> createState() => _ParentSitterDiscoveryState();
}

class _ParentSitterDiscoveryState extends State<ParentSitterDiscovery> {
  String _filter = 'Available';

  final List<Map<String, dynamic>> _sitters = const [
    {
      'name': 'Jordan P.',
      'rating': '4.9',
      'distance': '0.8 mi',
      'rate': '\$24',
      'availability': 'Free now',
      'match': '96%',
      'kind': 'gold',
      'services': ['Walks', 'Feeding', 'Medication'],
    },
    {
      'name': 'Priya N.',
      'rating': '4.8',
      'distance': '1.2 mi',
      'rate': '\$22',
      'availability': 'Free at 11:00',
      'match': '91%',
      'kind': '',
      'services': ['Daycare', 'Cats', 'Senior pets'],
    },
    {
      'name': 'Sam K.',
      'rating': '4.7',
      'distance': '2.0 mi',
      'rate': '\$20',
      'availability': 'Evening only',
      'match': '84%',
      'kind': '',
      'services': ['Walks', 'Large dogs', 'Photos'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filters = ['Available', 'Top rated', 'Near me'];

    return Scaffold(
      backgroundColor: PawlexColors.bgApp,
      appBar: AppBar(
        backgroundColor: PawlexColors.bgApp,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft, color: PawlexColors.textStrong),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Find caretaker',
          style: PawlexTheme.displayFont.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: PawlexColors.textStrong,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Text(
              'Search by distance, match quality, rate, and next available window.',
              style: PawlexTheme.sansFont.copyWith(
                fontSize: 14,
                height: 1.35,
                color: PawlexColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search sitters, services, neighborhoods',
                prefixIcon: const Icon(LucideIcons.search, size: 18),
                suffixIcon: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: PawlexColors.brandSubtle,
                    borderRadius: BorderRadius.circular(PawlexTheme.radiusSM),
                  ),
                  child: const Icon(LucideIcons.slidersHorizontal, size: 18, color: PawlexColors.brandText),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: filters.map((filter) {
                final selected = _filter == filter;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: PawlexTapSurface(
                      onTap: () => setState(() => _filter = filter),
                      selected: selected,
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                      semanticLabel: filter,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected ? PawlexColors.brand : PawlexColors.bgSurface,
                          borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                          border: Border.all(color: selected ? PawlexColors.brand : PawlexColors.border),
                          boxShadow: selected ? PawlexTheme.shadowSM : PawlexTheme.shadowXS,
                        ),
                        child: Text(
                          filter,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PawlexTheme.sansFont.copyWith(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w900,
                            color: selected ? Colors.white : PawlexColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            ..._sitters.map(_buildSitterCard),
          ],
        ),
      ),
    );
  }

  Widget _buildSitterCard(Map<String, dynamic> sitter) {
    final services = sitter['services'] as List<String>;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Avatar(
                label: (sitter['name'] as String)[0],
                kind: sitter['kind'] as String,
                size: 52,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sitter['name'] as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: PawlexTheme.displayFont.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: PawlexColors.textStrong,
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        _MiniMeta(icon: LucideIcons.star, label: sitter['rating'] as String),
                        _MiniMeta(icon: LucideIcons.mapPin, label: sitter['distance'] as String),
                        _MiniMeta(icon: LucideIcons.wallet, label: '${sitter['rate']}/30m'),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: PawlexColors.success50,
                  borderRadius: BorderRadius.circular(PawlexTheme.radiusSM),
                  border: Border.all(color: PawlexColors.success100),
                ),
                child: Text(
                  sitter['match'] as String,
                  style: PawlexTheme.sansFont.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    color: PawlexColors.success700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: services.map((service) => _Tag(label: service)).toList(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: PawlexColors.brandSubtle,
                    borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                  ),
                  child: Row(
                    children: [
                      const Icon(LucideIcons.calendarClock, size: 16, color: PawlexColors.brandText),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          sitter['availability'] as String,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PawlexTheme.sansFont.copyWith(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: PawlexColors.brandText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  if (widget.onBook != null) {
                    Navigator.of(context).pop();
                    widget.onBook!();
                  } else {
                    Navigator.of(context).push(
                      CustomPageTransition(
                        child: ParentBookVisit(onBooked: () => Navigator.of(context).pop()),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  minimumSize: Size.zero,
                ),
                child: const Text('Book'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniMeta extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MiniMeta({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: PawlexColors.textMuted),
        const SizedBox(width: 3),
        Text(
          label,
          style: PawlexTheme.sansFont.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: PawlexColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;

  const _Tag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: PawlexColors.warm100,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
        border: Border.all(color: PawlexColors.border),
      ),
      child: Text(
        label,
        style: PawlexTheme.sansFont.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: PawlexColors.textSecondary,
        ),
      ),
    );
  }
}
