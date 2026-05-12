import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/features/documents/domain/document_record.dart';
import 'package:casaadmin_torino/features/documents/presentation/providers/documents_providers.dart';
import 'package:casaadmin_torino/features/documents/presentation/widgets/document_card.dart';
import 'package:casaadmin_torino/features/documents/presentation/widgets/document_status_filter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DocumentsPage extends ConsumerStatefulWidget {
  const DocumentsPage({super.key});

  @override
  ConsumerState<DocumentsPage> createState() => _DocumentsPageState();
}

class _DocumentsPageState extends ConsumerState<DocumentsPage> {
  DocumentStatus? status;

  @override
  Widget build(BuildContext context) {
    final docsAsync = ref.watch(documentsProvider);
    return docsAsync.when(
      loading: () => const AppLoadingState(),
      error: (error, _) => AppErrorState(message: error.toString()),
      data: (documents) {
        final filtered = documents
            .where((doc) => status == null || doc.computedStatus == status)
            .toList();
        final expiring = documents.where((doc) => doc.computedStatus == DocumentStatus.expiringSoon).toList();
        final missing = documents.where((doc) => doc.computedStatus == DocumentStatus.missing).toList();
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AppSectionHeader(
              title: 'Documents',
              subtitle: 'Keep contracts, receipts, APE, PEC records, and tenant files together.',
              action: Wrap(
                spacing: 8,
                children: [
                  FilledButton.tonal(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Upload flow can be connected next.')),
                    ),
                    child: const Text('Upload document'),
                  ),
                  FilledButton.tonal(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Missing document workflow can be added next.')),
                    ),
                    child: const Text('Add missing document'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            DocumentStatusFilter(
              selectedStatus: status,
              onSelected: (value) => setState(() => status = value),
            ),
            const SizedBox(height: 16),
            if (expiring.isNotEmpty) ...[
              const AppSectionHeader(title: 'Expiring soon'),
              const SizedBox(height: 12),
              ...expiring.map((doc) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DocumentCard(document: doc),
                  )),
            ],
            if (missing.isNotEmpty) ...[
              const SizedBox(height: 16),
              const AppSectionHeader(title: 'Missing documents'),
              const SizedBox(height: 12),
              ...missing.map((doc) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DocumentCard(document: doc),
                  )),
            ],
            const SizedBox(height: 16),
            if (filtered.isEmpty)
              const AppEmptyState(
                title: 'No documents uploaded',
                message: 'Keep contracts, receipts, APE, PEC records, and tenant documents in one place.',
              )
            else
              ...filtered.map((doc) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DocumentCard(document: doc),
                  )),
          ],
        );
      },
    );
  }
}
