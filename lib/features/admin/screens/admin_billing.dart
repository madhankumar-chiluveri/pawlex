import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_feedback.dart';

class AdminBilling extends StatefulWidget {
  const AdminBilling({super.key});

  @override
  State<AdminBilling> createState() => _AdminBillingState();
}

class _AdminBillingState extends State<AdminBilling> {
  double _platformFee = 12;
  int _walkRate = 36;
  int _daycareRate = 78;
  bool _autoRelease = true;

  @override
  Widget build(BuildContext context) {
    final payrollTotal = 1184 + (_walkRate - 36) * 8 + (_daycareRate - 78) * 3;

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
          'Billing & payroll',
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
            _buildHeroCard(payrollTotal),
            const SizedBox(height: 16),
            _buildRatesCard(),
            const SizedBox(height: 16),
            _buildLedgerCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCard(int payrollTotal) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [PawlexColors.teal700, PawlexColors.teal900],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(PawlexTheme.radiusXL),
        boxShadow: PawlexTheme.shadowMD,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'NEXT PAYROLL RUN',
            style: PawlexTheme.eyebrowLabel.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 6),
          Text(
            '\$$payrollTotal',
            style: PawlexTheme.displayFont.copyWith(
              fontSize: 38,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _HeroMetric(label: 'Invoices', value: '18 open')),
              const SizedBox(width: 10),
              Expanded(child: _HeroMetric(label: 'Fees', value: '${_platformFee.toStringAsFixed(0)}%')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRatesCard() {
    return Container(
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
          Text('RATE MANAGEMENT', style: PawlexTheme.eyebrowLabel),
          const SizedBox(height: 12),
          _RateStepper(
            label: 'Walk base rate',
            value: _walkRate,
            onChanged: (value) => setState(() => _walkRate = value),
          ),
          const Divider(height: 20, color: PawlexColors.divider),
          _RateStepper(
            label: 'Daycare base rate',
            value: _daycareRate,
            onChanged: (value) => setState(() => _daycareRate = value),
          ),
          const Divider(height: 20, color: PawlexColors.divider),
          Text(
            'Platform fee ${_platformFee.toStringAsFixed(0)}%',
            style: PawlexTheme.sansFont.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: PawlexColors.textStrong,
            ),
          ),
          Slider(
            value: _platformFee,
            min: 5,
            max: 20,
            divisions: 15,
            activeColor: PawlexColors.brand,
            onChanged: (value) => setState(() => _platformFee = value),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _autoRelease,
            activeColor: PawlexColors.brand,
            onChanged: (value) => setState(() => _autoRelease = value),
            title: Text(
              'Release sitter payout after completed visit',
              style: PawlexTheme.sansFont.copyWith(
                fontSize: 13.5,
                fontWeight: FontWeight.w900,
                color: PawlexColors.textStrong,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () => PawlexFeedback.showToast(context, 'Rate schedule saved.', type: 'success'),
            icon: const Icon(LucideIcons.save, size: 17, color: Colors.white),
            label: const Text('Save billing rules'),
          ),
        ],
      ),
    );
  }

  Widget _buildLedgerCard() {
    final rows = [
      ('Maya R.', 'Walk · Bella', '\$36', 'Paid'),
      ('Dan L.', 'Walk · Coco', '\$48', 'Pending'),
      ('Eve T.', 'Daycare · Rex', '\$78', 'Ready'),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: PawlexColors.bgSurface,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusXL),
        border: Border.all(color: PawlexColors.border),
        boxShadow: PawlexTheme.shadowSM,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text('INVOICE LEDGER', style: PawlexTheme.eyebrowLabel),
          ),
          ...List.generate(rows.length, (index) {
            final row = rows[index];
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: PawlexColors.brandSubtle,
                          borderRadius: BorderRadius.circular(PawlexTheme.radiusSM),
                        ),
                        child: const Icon(LucideIcons.fileText, size: 18, color: PawlexColors.brandText),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              row.$1,
                              style: PawlexTheme.displayFont.copyWith(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w900,
                                color: PawlexColors.textStrong,
                              ),
                            ),
                            Text(
                              row.$2,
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
                          Text(
                            row.$3,
                            style: PawlexTheme.monoFont.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                              color: PawlexColors.textStrong,
                            ),
                          ),
                          Text(
                            row.$4,
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              color: row.$4 == 'Pending' ? PawlexColors.warning700 : PawlexColors.success700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (index < rows.length - 1) const Divider(height: 1, color: PawlexColors.divider),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  final String label;
  final String value;

  const _HeroMetric({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 9.5, color: Colors.white60)),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: PawlexTheme.sansFont.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _RateStepper extends StatelessWidget {
  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  const _RateStepper({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: PawlexTheme.sansFont.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: PawlexColors.textStrong,
            ),
          ),
        ),
        IconButton(
          tooltip: 'Decrease',
          onPressed: () => onChanged((value - 2).clamp(10, 200)),
          icon: const Icon(LucideIcons.minusCircle, color: PawlexColors.textSecondary),
        ),
        Text(
          '\$$value',
          style: PawlexTheme.monoFont.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: PawlexColors.brandText,
          ),
        ),
        IconButton(
          tooltip: 'Increase',
          onPressed: () => onChanged((value + 2).clamp(10, 200)),
          icon: const Icon(LucideIcons.plusCircle, color: PawlexColors.brandText),
        ),
      ],
    );
  }
}
