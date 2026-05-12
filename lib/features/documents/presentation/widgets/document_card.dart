import 'package:casaadmin_torino/app/widgets/status_badge.dart';
import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/features/documents/domain/document_record.dart';
import 'package:flutter/material.dart';

class DocumentCard extends StatelessWidget {
  const DocumentCard({
    super.key,
    required this.document,
  });

  final DocumentRecord document;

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
                Expanded(child: Text(document.title, style: Theme.of(context).textTheme.titleMedium)),
                StatusBadge(
                  label: document.computedStatus.label,
                  severity: switch (document.computedStatus) {
                    DocumentStatus.valid => BadgeSeverity.success,
                    DocumentStatus.expiringSoon => BadgeSeverity.warning,
                    DocumentStatus.expired => BadgeSeverity.danger,
                    DocumentStatus.missing => BadgeSeverity.warning,
                    DocumentStatus.draft => BadgeSeverity.accent,
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(document.documentType.label),
            if (document.expiryDate != null) ...[
              const SizedBox(height: 6),
              Text('Expiry ${DateFormatters.longDate(document.expiryDate)}'),
            ],
            const SizedBox(height: 10),
            Text(document.notes),
          ],
        ),
      ),
    );
  }
}
