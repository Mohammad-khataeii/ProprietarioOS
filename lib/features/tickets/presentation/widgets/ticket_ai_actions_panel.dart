import 'package:flutter/material.dart';

class TicketAiActionsPanel extends StatelessWidget {
  const TicketAiActionsPanel({
    super.key,
    required this.onTenantReply,
    required this.onContractorMessage,
    required this.onPecDraft,
    required this.onLetterDraft,
    required this.onEvidenceSummary,
    required this.onFormalNotice,
  });

  final VoidCallback onTenantReply;
  final VoidCallback onContractorMessage;
  final VoidCallback onPecDraft;
  final VoidCallback onLetterDraft;
  final VoidCallback onEvidenceSummary;
  final VoidCallback onFormalNotice;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('AI actions', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonal(onPressed: onTenantReply, child: const Text('Draft tenant reply')),
                FilledButton.tonal(onPressed: onContractorMessage, child: const Text('Draft contractor message')),
                FilledButton.tonal(onPressed: onPecDraft, child: const Text('Draft PEC message')),
                FilledButton.tonal(onPressed: onLetterDraft, child: const Text('Draft raccomandata A/R')),
                FilledButton.tonal(onPressed: onEvidenceSummary, child: const Text('Create evidence summary')),
                FilledButton.tonal(onPressed: onFormalNotice, child: const Text('Create formal notice')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
