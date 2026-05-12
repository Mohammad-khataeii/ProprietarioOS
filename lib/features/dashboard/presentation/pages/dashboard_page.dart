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
              _InfoCard('3 tickets need attention', '${summary.urgentTickets} urgent or overdue items across active properties.'),
              _InfoCard('2 tenant documents need review', '${summary.tenantsWithMissingDocuments} tenant files need a closer check.'),
              _InfoCard('Drafts waiting for review', '${summary.pendingFormalDrafts} PEC or formal drafts are already prepared.'),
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
