import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_widgets.dart';

class AdminLiveMap extends StatelessWidget {
  const AdminLiveMap({super.key});

  @override
  Widget build(BuildContext context) {
    final activeVisits = [
      ('Jordan P.', 'Bella', 'Walk', '0.9 mi', '24:13', PawlexColors.brand),
      ('Sam K.', 'Rex', 'Walk', '0.3 mi', '08:40', PawlexColors.accent),
      ('Priya N.', 'Milo', 'Daycare', 'At home', '11:30', PawlexColors.success600),
    ];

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
          'Live operations map',
          style: PawlexTheme.displayFont.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: PawlexColors.textStrong,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Container(
                margin: const EdgeInsets.fromLTRB(20, 8, 20, 14),
                decoration: BoxDecoration(
                  color: PawlexColors.teal50,
                  borderRadius: BorderRadius.circular(PawlexTheme.radiusXL),
                  border: Border.all(color: PawlexColors.border),
                  boxShadow: PawlexTheme.shadowMD,
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    const AnimatedMapRoute(progress: 0.72),
                    Positioned(
                      top: 16,
                      left: 16,
                      right: 16,
                      child: _MapBanner(activeCount: activeVisits.length),
                    ),
                    _LivePin(left: 0.22, top: 0.66, color: PawlexColors.brand, label: 'JP'),
                    _LivePin(left: 0.58, top: 0.48, color: PawlexColors.accent, label: 'SK'),
                    _LivePin(left: 0.74, top: 0.24, color: PawlexColors.success600, label: 'PN'),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Container(
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: PawlexColors.bgSurface,
                  borderRadius: BorderRadius.circular(PawlexTheme.radiusXL),
                  border: Border.all(color: PawlexColors.border),
                  boxShadow: PawlexTheme.shadowSM,
                ),
                child: ListView.separated(
                  itemCount: activeVisits.length,
                  separatorBuilder: (_, __) => const Divider(height: 1, color: PawlexColors.divider),
                  itemBuilder: (context, index) {
                    final visit = activeVisits[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: visit.$6.withOpacity(0.12),
                              shape: BoxShape.circle,
                              border: Border.all(color: visit.$6.withOpacity(0.32)),
                            ),
                            child: Icon(LucideIcons.radio, color: visit.$6, size: 18),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${visit.$1} · ${visit.$2}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: PawlexTheme.displayFont.copyWith(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                    color: PawlexColors.textStrong,
                                  ),
                                ),
                                Text(
                                  '${visit.$3} · ${visit.$4}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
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
                              const StatusBadge(status: 'progress'),
                              const SizedBox(height: 4),
                              Text(
                                visit.$5,
                                style: PawlexTheme.monoFont.copyWith(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w800,
                                  color: PawlexColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapBanner extends StatelessWidget {
  final int activeCount;

  const _MapBanner({required this.activeCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: PawlexColors.bgSurface.withOpacity(0.94),
        borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
        border: Border.all(color: PawlexColors.border),
        boxShadow: PawlexTheme.shadowSM,
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.satellite, size: 18, color: PawlexColors.brandText),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$activeCount live visits · GPS heartbeat under 8 sec',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PawlexTheme.sansFont.copyWith(
                fontSize: 12.5,
                fontWeight: FontWeight.w900,
                color: PawlexColors.textStrong,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LivePin extends StatelessWidget {
  final double left;
  final double top;
  final Color color;
  final String label;

  const _LivePin({
    required this.left,
    required this.top,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: FractionallySizedBox(
        alignment: Alignment(left * 2 - 1, top * 2 - 1),
        widthFactor: 0.16,
        heightFactor: 0.16,
        child: Center(
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.28),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: PawlexTheme.sansFont.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                color: color == PawlexColors.accent ? PawlexColors.textOnAccent : Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
