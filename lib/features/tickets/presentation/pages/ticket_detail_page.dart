import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/core/models/app_exception.dart';
import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/core/utils/money_formatters.dart';
import 'package:casaadmin_torino/features/assistant/domain/ai_draft.dart';
import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:casaadmin_torino/features/costs/presentation/providers/costs_providers.dart';
import 'package:casaadmin_torino/features/costs/presentation/widgets/cost_card.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:casaadmin_torino/features/tickets/presentation/providers/tickets_providers.dart';
import 'package:casaadmin_torino/features/tickets/presentation/widgets/ticket_ai_actions_panel.dart';
import 'package:casaadmin_torino/features/tickets/presentation/widgets/ticket_risk_flags.dart';
import 'package:casaadmin_torino/features/tickets/presentation/widgets/ticket_timeline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TicketDetailPage extends ConsumerWidget {
  const TicketDetailPage({super.key, required this.ticketId});

  final String ticketId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketAsync = ref.watch(ticketByIdProvider(ticketId));
    final costsAsync = ref.watch(costsProvider);
    if (ticketAsync.isLoading || costsAsync.isLoading) {
      return const AppLoadingState();
    }
    if (ticketAsync.hasError || costsAsync.hasError) {
      return const AppErrorState(message: 'Could not load ticket detail.');
    }

    final ticket = ticketAsync.valueOrNull;
    if (ticket == null) {
      return const AppEmptyState(
        title: 'Ticket not found',
        message: 'This ticket record could not be found.',
      );
    }
    final linkedCosts = costsAsync.value!.where((item) => item.ticketId == ticketId).toList();

    Future<void> generate(
      Future<AiDraft> Function() action,
      String successMessage,
    ) async {
      try {
        await action();
        ref.read(assistantRefreshProvider.notifier).state++;
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(successMessage)));
        }
      } on AppException catch (error) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.message)));
        }
      }
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        AppSectionHeader(
          title: ticket.title,
          subtitle: '${ticket.category.label} • ${ticket.status.label}',
          action: Wrap(
            spacing: 8,
            children: [
              FilledButton.tonal(
                onPressed: () async {
                  final selectedStatus = await showModalBottomSheet<TicketStatus>(
                    context: context,
                    builder: (context) => SafeArea(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          for (final status in TicketStatus.values)
                            ListTile(
                              title: Text(status.label),
                              onTap: () => Navigator.of(context).pop(status),
                            ),
                        ],
                      ),
                    ),
                  );
                  if (selectedStatus == null) return;
                  try {
                    await ref.read(ticketsRepositoryProvider).updateTicketStatus(
                          ticketId,
                          selectedStatus,
                        );
                    ref.read(ticketsRefreshProvider.notifier).state++;
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Ticket status updated to ${selectedStatus.label}.')),
                      );
                    }
                  } on AppException catch (error) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(error.message)),
                      );
                    }
                  }
                },
                child: const Text('Update status'),
              ),
              FilledButton.tonal(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Attachment upload is coming in the Supabase version.')),
                ),
                child: const Text('Add attachment'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ticket.description),
                const SizedBox(height: 12),
                Text('Reported ${DateFormatters.longDate(ticket.reportedAt)}'),
                if (ticket.dueDate != null) Text('Due ${DateFormatters.longDate(ticket.dueDate)}'),
                if (ticket.nextAction != null) Text('Next action: ${ticket.nextAction}'),
                if (ticket.estimatedCost != null) Text('Estimated ${MoneyFormatters.eur(ticket.estimatedCost)}'),
                if (ticket.actualCost != null) Text('Actual ${MoneyFormatters.eur(ticket.actualCost)}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        TicketRiskFlags(riskFlags: ticket.riskFlags),
        const SizedBox(height: 16),
        TicketTimeline(ticket: ticket),
        const SizedBox(height: 16),
        TicketAiActionsPanel(
          onTenantReply: () => generate(
            () => ref.read(assistantRepositoryProvider).generateTenantReply(
                  ticketId: ticketId,
                  tone: AiTone.friendly,
                  language: 'English',
                ),
            'Tenant reply draft created.',
          ),
          onContractorMessage: () => generate(
            () => ref.read(assistantRepositoryProvider).generateContractorMessage(
                  ticketId: ticketId,
                  tone: AiTone.neutral,
                  language: 'English',
                ),
            'Contractor message draft created.',
          ),
          onPecDraft: () => generate(
            () => ref.read(assistantRepositoryProvider).generatePecMessage(
                  ticketId: ticketId,
                  tone: AiTone.formal,
                  language: 'Italian',
                ),
            'PEC draft created.',
          ),
          onLetterDraft: () => generate(
            () => ref.read(assistantRepositoryProvider).generateRegisteredLetterText(
                  ticketId: ticketId,
                  tone: AiTone.formal,
                  language: 'Italian',
                ),
            'Raccomandata draft created.',
          ),
          onEvidenceSummary: () => generate(
            () => ref.read(assistantRepositoryProvider).generateEvidenceSummary(
                  ticketId: ticketId,
                  language: 'English',
                ),
            'Evidence summary created.',
          ),
          onFormalNotice: () => generate(
            () => ref.read(assistantRepositoryProvider).generateFormalNoticeDraft(
                  ticketId: ticketId,
                  tone: AiTone.firm,
                  language: 'Italian',
                ),
            'Formal notice draft created.',
          ),
        ),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Linked costs'),
        const SizedBox(height: 12),
        if (linkedCosts.isEmpty)
          const AppEmptyState(
            title: 'No linked costs',
            message: 'Add repair or admin costs when the financial picture becomes clearer.',
          )
        else
          ...linkedCosts.map((cost) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: CostCard(cost: cost),
              )),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              '${ticket.attachmentCount} attachments are tracked in metadata only in this build.',
            ),
          ),
        ),
      ],
    );
  }
}
