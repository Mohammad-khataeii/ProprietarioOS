import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter/material.dart';

class UrgentTicketPanel extends StatelessWidget {
  const UrgentTicketPanel({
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
            const AppSectionHeader(
              title: 'Urgent tickets',
              subtitle: 'Issues that need attention first',
            ),
            const SizedBox(height: 16),
            for (final ticket in tickets)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(ticket.title),
                subtitle: Text(ticket.nextAction ?? 'Review next action'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => onOpen(ticket.id),
              ),
          ],
        ),
      ),
    );
  }
}
