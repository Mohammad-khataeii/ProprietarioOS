import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/features/dashboard/presentation/providers/dashboard_providers.dart';
import 'package:casaadmin_torino/features/dashboard/presentation/widgets/dashboard_metric_grid.dart';
import 'package:casaadmin_torino/features/dashboard/presentation/widgets/recent_activity_panel.dart';
import 'package:casaadmin_torino/features/dashboard/presentation/widgets/upcoming_deadline_panel.dart';
import 'package:casaadmin_torino/features/dashboard/presentation/widgets/urgent_ticket_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(dashboardSummaryProvider);
    return summaryAsync.when(
      loading: () => const AppLoadingState(message: 'Loading Torino admin overview...'),
      error: (error, _) => AppErrorState(message: error.toString()),
      data: (summary) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const AppSectionHeader(
            title: 'Operational dashboard',
            subtitle:
                'Track repairs, documents, deadlines, and communication drafts in one place.',
          ),
          const SizedBox(height: 20),
          DashboardMetricGrid(summary: summary),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _InfoCard(
                _countLabel(
                  summary.ticketsNeedingAttention,
                  singular: 'ticket needs attention',
                  plural: 'tickets need attention',
                  zero: 'No tickets need attention',
                ),
                '${summary.urgentTickets} urgent or overdue items across active properties.',
              ),
              _InfoCard(
                _countLabel(
                  summary.tenantsWithMissingDocuments,
                  singular: 'tenant document needs review',
                  plural: 'tenant documents need review',
                  zero: 'No tenant documents need review',
                ),
                '${summary.documentsExpiringSoon} expiring files are already on the radar.',
              ),
              _InfoCard(
                _countLabel(
                  summary.pendingFormalDrafts,
                  singular: 'draft is waiting for review',
                  plural: 'drafts are waiting for review',
                  zero: 'No drafts are waiting for review',
                ),
                '${summary.depositDisputes} deposit disputes and ${summary.unpaidRentItems} payment issues currently tracked.',
              ),
            ],
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final vertical = constraints.maxWidth < 1000;
              final children = [
                Expanded(
                  child: UrgentTicketPanel(
                    tickets: summary.urgentTicketsList,
                    onOpen: (ticketId) => context.go('/tickets/$ticketId'),
                  ),
                ),
                Expanded(
                  child: UpcomingDeadlinePanel(
                    tickets: summary.upcomingDeadlines,
                    onOpen: (ticketId) => context.go('/tickets/$ticketId'),
                  ),
                ),
              ];
              return vertical
                  ? Column(children: [children[0], const SizedBox(height: 12), children[1]])
                  : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      children[0],
                      const SizedBox(width: 12),
                      children[1],
                    ]);
            },
          ),
          const SizedBox(height: 20),
          const AppSectionHeader(title: 'Recent activity'),
          const SizedBox(height: 12),
          RecentActivityPanel(items: summary.recentActivity),
        ],
      ),
    );
  }
}

String _countLabel(
  int count, {
  required String singular,
  required String plural,
  required String zero,
}) {
  if (count == 0) return zero;
  if (count == 1) return '1 $singular';
  return '$count $plural';
}

class _InfoCard extends StatelessWidget {
  const _InfoCard(this.title, this.body);
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(body),
            ],
          ),
        ),
      ),
    );
  }
}
