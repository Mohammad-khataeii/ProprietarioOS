import 'package:casaadmin_torino/app/widgets/status_badge.dart';
import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/core/utils/money_formatters.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_record.dart';
import 'package:flutter/material.dart';

class CostCard extends StatelessWidget {
  const CostCard({
    super.key,
    required this.cost,
  });

  final CostRecord cost;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(cost.title, style: Theme.of(context).textTheme.titleMedium)),
                StatusBadge(
                  label: cost.paymentStatus.label,
                  severity: switch (cost.paymentStatus) {
                    PaymentStatus.paid || PaymentStatus.reimbursed => BadgeSeverity.success,
                    PaymentStatus.disputed => BadgeSeverity.danger,
                    PaymentStatus.unpaid || PaymentStatus.scheduled => BadgeSeverity.warning,
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('${MoneyFormatters.eur(cost.amount)} • ${cost.category.label}'),
            const SizedBox(height: 8),
            Text('Date ${DateFormatters.longDate(cost.date)}'),
            if (cost.vendorName != null) Text(cost.vendorName!),
            const SizedBox(height: 8),
            Text(cost.notes),
          ],
        ),
      ),
    );
  }
}
