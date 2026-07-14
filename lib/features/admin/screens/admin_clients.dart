import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../bloc/admin_bloc.dart';
import '../bloc/admin_event.dart';
import '../bloc/admin_state.dart';

class AdminClients extends StatefulWidget {
  const AdminClients({super.key});

  @override
  State<AdminClients> createState() => _AdminClientsState();
}

class _AdminClientsState extends State<AdminClients> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _allClients = [
    {
      'n': 'Maya R.',
      'pets': 'Bella, Milo',
      'visits': 18,
      'plan': 'Premium',
      'label': 'M'
    },
    {
      'n': 'Dan L.',
      'pets': 'Coco',
      'visits': 6,
      'plan': '',
      'label': 'D'
    },
    {
      'n': 'Eve T.',
      'pets': 'Luna, Rex',
      'visits': 24,
      'plan': 'Premium',
      'label': 'E'
    },
    {
      'n': 'Marco S.',
      'pets': 'Pepper',
      'visits': 3,
      'plan': '',
      'label': 'M'
    },
  ];

  @override
  void initState() {
    super.initState();
    // Dispatch initial empty query
    context.read<AdminBloc>().add(AdminSearchClients(''));
    _searchController.addListener(() {
      context.read<AdminBloc>().add(AdminSearchClients(_searchController.text));
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
                        Text('Directory', style: PawlexTheme.eyebrowLabel),
                        Text(
                          'Clients & pets',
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
                      icon: const Icon(LucideIcons.plus, size: 22, color: PawlexColors.text),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),

            // Search and List content
            Expanded(
              child: BlocBuilder<AdminBloc, AdminState>(
                builder: (context, state) {
                  final query = state.searchQuery.trim().toLowerCase();
                  final filteredClients = _allClients.where((c) {
                    final name = c['n'].toString().toLowerCase();
                    final pets = c['pets'].toString().toLowerCase();
                    return name.contains(query) || pets.contains(query);
                  }).toList();

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 12),
                        // Search Bar input
                        Container(
                          height: 52,
                          decoration: BoxDecoration(
                            color: PawlexColors.bgSurface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: PawlexColors.borderStrong, width: 1.5),
                            boxShadow: PawlexTheme.shadowXS,
                          ),
                          child: TextField(
                            controller: _searchController,
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: PawlexColors.textStrong,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Search clients, pets...',
                              prefixIcon: Icon(
                                LucideIcons.search,
                                size: 18,
                                color: PawlexColors.textMuted,
                              ),
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Clients ledger container card
                        Expanded(
                          child: SingleChildScrollView(
                            child: Container(
                              decoration: BoxDecoration(
                                color: PawlexColors.bgSurface,
                                borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                                border: Border.all(color: PawlexColors.border, width: 1.0),
                                boxShadow: PawlexTheme.shadowSM,
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              child: filteredClients.isEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.all(24.0),
                                      child: Center(
                                        child: Text(
                                          'No clients or pets match "$query"',
                                          textAlign: TextAlign.center,
                                          style: PawlexTheme.sansFont.copyWith(color: PawlexColors.textMuted),
                                        ),
                                      ),
                                    )
                                  : Column(
                                      children: List.generate(filteredClients.length, (index) {
                                        final c = filteredClients[index];
                                        final bool hasPremium = (c['plan'] as String).isNotEmpty;

                                        return Column(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                                              child: Row(
                                                children: [
                                                  Avatar(
                                                    label: c['label'] as String,
                                                    kind: hasPremium ? 'gold' : '',
                                                    size: 42,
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
                                                                fontSize: 15.5,
                                                                fontWeight: FontWeight.w800,
                                                                color: PawlexColors.textStrong,
                                                              ),
                                                            ),
                                                            if (hasPremium) ...[
                                                              const SizedBox(width: 6),
                                                              Container(
                                                                padding: const EdgeInsets.symmetric(
                                                                    horizontal: 6, vertical: 2),
                                                                decoration: BoxDecoration(
                                                                  color: PawlexColors.gold100,
                                                                  borderRadius:
                                                                      BorderRadius.circular(PawlexTheme.radiusXS),
                                                                  border: Border.all(
                                                                      color: PawlexColors.gold200, width: 1.0),
                                                                ),
                                                                child: Text(
                                                                  c['plan'] as String,
                                                                  style: PawlexTheme.sansFont.copyWith(
                                                                    fontSize: 9.5,
                                                                    color: PawlexColors.gold800,
                                                                    fontWeight: FontWeight.bold,
                                                                  ),
                                                                ),
                                                              )
                                                            ],
                                                          ],
                                                        ),
                                                        Text(
                                                          '${c['pets']} · ${c['visits']} visits',
                                                          style: PawlexTheme.sansFont.copyWith(
                                                            fontSize: 13,
                                                            color: PawlexColors.textSecondary,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const Icon(
                                                    LucideIcons.chevronRight,
                                                    size: 20,
                                                    color: PawlexColors.textMuted,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            if (index < filteredClients.length - 1)
                                              const Divider(color: PawlexColors.divider, height: 1.0),
                                          ],
                                        );
                                      }),
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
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
