import 'package:casaadmin_torino/app/widgets/status_badge.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter/material.dart';

class TicketRiskFlags extends StatelessWidget {
  const TicketRiskFlags({
    super.key,
    required this.riskFlags,
  });

  final List<TicketRiskFlag> riskFlags;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final flag in riskFlags)
          StatusBadge(label: flag.label, severity: BadgeSeverity.warning),
      ],
    );
  }
}
