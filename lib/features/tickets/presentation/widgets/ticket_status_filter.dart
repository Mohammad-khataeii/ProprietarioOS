import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter/material.dart';

class TicketStatusFilter extends StatelessWidget {
  const TicketStatusFilter({
    super.key,
    required this.selectedStatus,
    required this.onSelected,
  });

  final TicketStatus? selectedStatus;
  final ValueChanged<TicketStatus?> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        ChoiceChip(
          label: const Text('All'),
          selected: selectedStatus == null,
          onSelected: (_) => onSelected(null),
        ),
        for (final status in TicketStatus.values)
          ChoiceChip(
            label: Text(status.label),
            selected: selectedStatus == status,
            onSelected: (_) => onSelected(status),
          ),
      ],
    );
  }
}
