import 'package:casaadmin_torino/app/widgets/status_badge.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter/material.dart';

class PriorityBadge extends StatelessWidget {
  const PriorityBadge({
    super.key,
    required this.priority,
  });

  final TicketPriority priority;

  @override
  Widget build(BuildContext context) {
    return StatusBadge(
      label: priority.label,
      severity: switch (priority) {
        TicketPriority.low => BadgeSeverity.neutral,
        TicketPriority.medium => BadgeSeverity.warning,
        TicketPriority.high => BadgeSeverity.accent,
        TicketPriority.urgent => BadgeSeverity.danger,
      },
      icon: switch (priority) {
        TicketPriority.low => Icons.low_priority,
        TicketPriority.medium => Icons.flag_outlined,
        TicketPriority.high => Icons.priority_high,
        TicketPriority.urgent => Icons.warning_amber_rounded,
      },
    );
  }
}
