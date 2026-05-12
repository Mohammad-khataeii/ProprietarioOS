import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/app/widgets/search_filter_bar.dart';
import 'package:casaadmin_torino/features/tenants/presentation/providers/tenants_providers.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:casaadmin_torino/features/tickets/presentation/providers/tickets_providers.dart';
import 'package:casaadmin_torino/features/tickets/presentation/widgets/ticket_card.dart';
import 'package:casaadmin_torino/features/tickets/presentation/widgets/ticket_status_filter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TicketsPage extends ConsumerStatefulWidget {
  const TicketsPage({super.key});

  @override
  ConsumerState<TicketsPage> createState() => _TicketsPageState();
}

class _TicketsPageState extends ConsumerState<TicketsPage> {
  TicketFilterState filters = const TicketFilterState();

  @override
  Widget build(BuildContext context) {
    final ticketsAsync = ref.watch(filteredTicketsProvider(filters));
    final tenantsAsync = ref.watch(tenantsProvider);
    if (ticketsAsync.isLoading || tenantsAsync.isLoading) {
      return const AppLoadingState();
    }
    if (ticketsAsync.hasError || tenantsAsync.hasError) {
      return const AppErrorState(message: 'Could not load tickets.');
    }
    final tickets = ticketsAsync.value!;
    final tenants = tenantsAsync.value!;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        AppSectionHeader(
          title: 'Tickets',
          subtitle: 'Track repairs, payment issues, document follow-up, and disputes in one queue.',
          action: FilledButton(
            onPressed: () => context.go('/tickets/new'),
            child: const Text('Create ticket'),
          ),
        ),
        const SizedBox(height: 16),
        SearchFilterBar(
          hintText: 'Search by issue, detail, or category',
          onChanged: (value) => setState(() => filters = TicketFilterState(
                query: value,
                status: filters.status,
                priority: filters.priority,
                category: filters.category,
              )),
          filters: [
            TicketStatusFilter(
              selectedStatus: filters.status,
              onSelected: (value) => setState(() => filters = TicketFilterState(
                    query: filters.query,
                    status: value,
                    priority: filters.priority,
                    category: filters.category,
                  )),
            ),
            DropdownButton<TicketPriority?>(
              value: filters.priority,
              hint: const Text('Priority'),
              items: [
                const DropdownMenuItem<TicketPriority?>(value: null, child: Text('All priorities')),
                ...TicketPriority.values.map((priority) => DropdownMenuItem(value: priority, child: Text(priority.label))),
              ],
              onChanged: (value) => setState(() => filters = TicketFilterState(
                    query: filters.query,
                    status: filters.status,
                    priority: value,
                    category: filters.category,
                  )),
            ),
            DropdownButton<TicketCategory?>(
              value: filters.category,
              hint: const Text('Category'),
              items: [
                const DropdownMenuItem<TicketCategory?>(value: null, child: Text('All categories')),
                ...TicketCategory.values.map((category) => DropdownMenuItem(value: category, child: Text(category.label))),
              ],
              onChanged: (value) => setState(() => filters = TicketFilterState(
                    query: filters.query,
                    status: filters.status,
                    priority: filters.priority,
                    category: value,
                  )),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (tickets.isEmpty)
          const AppEmptyState(
            title: 'No tickets yet',
            message: 'Create a ticket when a tenant reports a repair, document issue, or payment problem.',
          )
        else
          ...tickets.map((ticket) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TicketCard(
                  ticket: ticket,
                  location: ticket.propertyId,
                  tenantName: tenants.where((item) => item.id == ticket.tenantId).firstOrNull?.fullName,
                  onTap: () => context.go('/tickets/${ticket.id}'),
                ),
              )),
      ],
    );
  }
}
