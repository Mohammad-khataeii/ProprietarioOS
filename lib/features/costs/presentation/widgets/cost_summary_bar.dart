import 'package:casaadmin_torino/core/utils/money_formatters.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_summary.dart';
import 'package:flutter/material.dart';

class CostSummaryBar extends StatelessWidget {
  const CostSummaryBar({
    super.key,
    required this.summary,
  });

  final CostSummary summary;

  @override
  Widget build(BuildContext context) {
    final items = [
      ('This month', summary.totalThisMonth),
      ('Paid', summary.totalPaid),
      ('Unpaid', summary.totalUnpaid),
      ('Disputed', summary.totalDisputed),
    ];
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final item in items)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: 180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.$1),
                    const SizedBox(height: 8),
                    Text(
                      MoneyFormatters.eur(item.$2),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
