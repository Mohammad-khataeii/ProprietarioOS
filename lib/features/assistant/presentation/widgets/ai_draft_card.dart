import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/features/assistant/domain/ai_draft.dart';
import 'package:flutter/material.dart';

class AiDraftCard extends StatelessWidget {
  const AiDraftCard({
    super.key,
    required this.draft,
  });

  final AiDraft draft;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(draft.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('${draft.draftType.name} • ${draft.language}'),
            const SizedBox(height: 8),
            Text(
              draft.body,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(DateFormatters.longDate(draft.createdAt)),
                const Spacer(),
                OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Copy action can be added next.')),
                    );
                  },
                  child: const Text('Copy'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
