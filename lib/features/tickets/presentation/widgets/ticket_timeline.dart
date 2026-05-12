import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter/material.dart';

class TicketTimeline extends StatelessWidget {
  const TicketTimeline({
    super.key,
    required this.ticket,
  });

  final MaintenanceTicket ticket;

  @override
  Widget build(BuildContext context) {
    final entries = [
      'Reported ${DateFormatters.longDate(ticket.reportedAt)}',
      'Current status: ${ticket.status.label}',
      if (ticket.dueDate != null) 'Due ${DateFormatters.longDate(ticket.dueDate)}',
      if (ticket.resolvedAt != null) 'Resolved ${DateFormatters.longDate(ticket.resolvedAt)}',
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Timeline', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            for (final entry in entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(entry),
              ),
          ],
        ),
      ),
    );
  }
}
