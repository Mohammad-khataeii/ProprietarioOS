import 'package:casaadmin_torino/app/widgets/priority_badge.dart';
import 'package:casaadmin_torino/app/widgets/status_badge.dart';
import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/core/utils/money_formatters.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter/material.dart';

class TicketCard extends StatelessWidget {
  const TicketCard({
    super.key,
    required this.ticket,
    required this.location,
    required this.tenantName,
    required this.onTap,
  });

  final MaintenanceTicket ticket;
  final String location;
  final String? tenantName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ticket.title, style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 6),
                        Text(location),
                        if (tenantName != null) Text(tenantName!),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      StatusBadge(
                        label: ticket.status.label,
                        severity: ticket.isClosed
                            ? BadgeSeverity.success
                            : ticket.isUrgent
                                ? BadgeSeverity.danger
                                : BadgeSeverity.neutral,
                      ),
                      const SizedBox(height: 8),
                      PriorityBadge(priority: ticket.priority),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(ticket.category.label),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (ticket.nextAction != null)
                    _ChipText('Next: ${ticket.nextAction}'),
                  if (ticket.dueDate != null)
                    _ChipText('Due ${DateFormatters.shortDate(ticket.dueDate)}'),
                  _ChipText('${ticket.attachmentCount} attachments'),
                  if (ticket.estimatedCost != null)
                    _ChipText('Est. ${MoneyFormatters.eur(ticket.estimatedCost)}'),
                  if (ticket.actualCost != null)
                    _ChipText('Actual ${MoneyFormatters.eur(ticket.actualCost)}'),
                ],
              ),
              if (ticket.riskFlags.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final flag in ticket.riskFlags.take(3))
                      StatusBadge(
                        label: flag.label,
                        severity: BadgeSeverity.warning,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ChipText extends StatelessWidget {
  const _ChipText(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text),
    );
  }
}
