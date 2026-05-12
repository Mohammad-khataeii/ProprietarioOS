import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/features/assistant/domain/ai_draft.dart';
import 'package:casaadmin_torino/features/assistant/presentation/providers/assistant_providers.dart';
import 'package:casaadmin_torino/features/assistant/presentation/widgets/ai_draft_card.dart';
import 'package:casaadmin_torino/features/assistant/presentation/widgets/assistant_action_card.dart';
import 'package:casaadmin_torino/features/assistant/presentation/widgets/assistant_disclaimer.dart';
import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:casaadmin_torino/features/properties/presentation/providers/properties_providers.dart';
import 'package:casaadmin_torino/features/tickets/presentation/providers/tickets_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AssistantPage extends ConsumerWidget {
  const AssistantPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draftsAsync = ref.watch(recentAiDraftsProvider);
    final ticketsAsync = ref.watch(ticketsProvider);
    final propertiesAsync = ref.watch(propertiesProvider);

    Future<void> createDraft(Future<AiDraft> Function() action, String message) async {
      await action();
      ref.read(assistantRefreshProvider.notifier).state++;
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      }
    }

    return draftsAsync.when(
      loading: () => const AppLoadingState(),
      error: (error, _) => AppErrorState(message: error.toString()),
      data: (drafts) {
        if (ticketsAsync.isLoading || propertiesAsync.isLoading) {
          return const AppLoadingState(message: 'Loading assistant context...');
        }
        if (ticketsAsync.hasError || propertiesAsync.hasError) {
          return const AppErrorState(message: 'Could not load assistant context.');
        }

        final tickets = ticketsAsync.valueOrNull ?? const [];
        final properties = propertiesAsync.valueOrNull ?? const [];
        if (tickets.isEmpty || properties.isEmpty) {
          return const AppEmptyState(
            title: 'Assistant needs a live record',
            message: 'Create at least one property and one ticket before generating admin drafts.',
          );
        }

        return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const AppSectionHeader(
            title: 'Assistant',
            subtitle: 'Generate clean admin drafts before they turn into disputes or missed follow-up.',
          ),
          const SizedBox(height: 16),
          const AssistantDisclaimer(),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 1000 ? 3 : constraints.maxWidth > 680 ? 2 : 1;
              final actions = [
                AssistantActionCard(
                  title: 'Draft landlord reply',
                  description: 'Prepare a calm response for a tenant issue already on file.',
                  icon: Icons.reply_outlined,
                  buttonLabel: 'Create draft',
                  onPressed: () => createDraft(
                    () => ref.read(assistantRepositoryProvider).generateTenantReply(
                          ticketId: tickets.first.id,
                          tone: AiTone.friendly,
                          language: 'English',
                        ),
                    'Landlord reply draft created.',
                  ),
                ),
                AssistantActionCard(
                  title: 'Draft contractor request',
                  description: 'Ask for availability, photos, and timing for repair work.',
                  icon: Icons.handyman_outlined,
                  buttonLabel: 'Create draft',
                  onPressed: () => createDraft(
                    () => ref.read(assistantRepositoryProvider).generateContractorMessage(
                          ticketId: tickets.first.id,
                          tone: AiTone.neutral,
                          language: 'English',
                        ),
                    'Contractor request draft created.',
                  ),
                ),
                AssistantActionCard(
                  title: 'Draft PEC message',
                  description: 'Prepare a reviewable communication for a formal channel.',
                  icon: Icons.mark_email_read_outlined,
                  buttonLabel: 'Create draft',
                  onPressed: () => createDraft(
                    () => ref.read(assistantRepositoryProvider).generatePecMessage(
                          ticketId: tickets.first.id,
                          tone: AiTone.formal,
                          language: 'Italian',
                        ),
                    'PEC draft created.',
                  ),
                ),
                AssistantActionCard(
                  title: 'Draft raccomandata A/R text',
                  description: 'Prepare a paper notice draft before sending anything formal.',
                  icon: Icons.local_post_office_outlined,
                  buttonLabel: 'Create draft',
                  onPressed: () => createDraft(
                    () => ref.read(assistantRepositoryProvider).generateRegisteredLetterText(
                          ticketId: tickets.first.id,
                          tone: AiTone.formal,
                          language: 'Italian',
                        ),
                    'Raccomandata draft created.',
                  ),
                ),
                AssistantActionCard(
                  title: 'Explain missing tenant documents',
                  description: 'Summarize what still needs review in the tenant file.',
                  icon: Icons.badge_outlined,
                  buttonLabel: 'Create draft',
                  onPressed: () => createDraft(
                    () => ref.read(assistantRepositoryProvider).generateEvidenceSummary(
                          ticketId: tickets.last.id,
                          language: 'English',
                        ),
                    'Missing document summary created.',
                  ),
                ),
                AssistantActionCard(
                  title: 'Summarize property situation for accountant',
                  description: 'Bundle repair and cost context before sending to the commercialista.',
                  icon: Icons.calculate_outlined,
                  buttonLabel: 'Create draft',
                  onPressed: () => createDraft(
                    () => ref.read(assistantRepositoryProvider).generateAccountantSummary(
                          propertyId: properties.last.id,
                          language: 'English',
                        ),
                    'Accountant summary created.',
                  ),
                ),
              ];

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: actions.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.2,
                ),
                itemBuilder: (_, index) => actions[index],
              );
            },
          ),
          const SizedBox(height: 16),
          const AppSectionHeader(title: 'Recent drafts'),
          const SizedBox(height: 12),
          ...drafts.map((draft) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AiDraftCard(draft: draft),
              )),
        ],
      );
      },
    );
  }
}
