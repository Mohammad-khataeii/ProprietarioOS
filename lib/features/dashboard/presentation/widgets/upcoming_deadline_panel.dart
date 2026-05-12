import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter/material.dart';

class UpcomingDeadlinePanel extends StatelessWidget {
  const UpcomingDeadlinePanel({
    super.key,
    required this.tickets,
    required this.onOpen,
  });

  final List<MaintenanceTicket> tickets;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Upcoming deadlines', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            for (final ticket in tickets.take(5))
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(ticket.title),
                subtitle: Text('Due ${DateFormatters.longDate(ticket.dueDate)}'),
                onTap: () => onOpen(ticket.id),
              ),
          ],
        ),
      ),
    );
  }
}
