import 'package:casaadmin_torino/features/documents/domain/document_record.dart';
import 'package:flutter/material.dart';

class DocumentStatusFilter extends StatelessWidget {
  const DocumentStatusFilter({
    super.key,
    required this.selectedStatus,
    required this.onSelected,
  });

  final DocumentStatus? selectedStatus;
  final ValueChanged<DocumentStatus?> onSelected;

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
        for (final status in DocumentStatus.values)
          ChoiceChip(
            label: Text(status.label),
            selected: selectedStatus == status,
            onSelected: (_) => onSelected(status),
          ),
      ],
    );
  }
}
