import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/features/costs/presentation/providers/costs_providers.dart';
import 'package:casaadmin_torino/features/costs/presentation/widgets/cost_card.dart';
import 'package:casaadmin_torino/features/documents/presentation/providers/documents_providers.dart';
import 'package:casaadmin_torino/features/documents/presentation/widgets/document_card.dart';
import 'package:casaadmin_torino/features/properties/presentation/providers/properties_providers.dart';
import 'package:casaadmin_torino/features/tenants/presentation/providers/tenants_providers.dart';
import 'package:casaadmin_torino/features/tickets/presentation/providers/tickets_providers.dart';
import 'package:casaadmin_torino/features/tickets/presentation/widgets/ticket_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class UnitDetailPage extends ConsumerWidget {
  const UnitDetailPage({
    super.key,
    required this.propertyId,
    required this.unitId,
  });

  final String propertyId;
  final String unitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unitAsync = ref.watch(unitByIdProvider(unitId));
    final tenantsAsync = ref.watch(tenantsProvider);
    final ticketsAsync = ref.watch(ticketsProvider);
    final docsAsync = ref.watch(documentsProvider);
    final costsAsync = ref.watch(costsProvider);

    if ([unitAsync, tenantsAsync, ticketsAsync, docsAsync, costsAsync].any((item) => item.isLoading)) {
      return const AppLoadingState();
    }
    if ([unitAsync, tenantsAsync, ticketsAsync, docsAsync, costsAsync].any((item) => item.hasError)) {
      return const AppErrorState(message: 'Could not load unit detail.');
    }

    final unit = unitAsync.valueOrNull;
    if (unit == null) {
      return const AppEmptyState(
        title: 'Unit not found',
        message: 'This unit record could not be found.',
      );
    }
    final tenants = tenantsAsync.value!.where((item) => item.unitId == unitId).toList();
    final tickets = ticketsAsync.value!.where((item) => item.unitId == unitId).toList();
    final docs = docsAsync.value!.where((item) => item.unitId == unitId).toList();
    final costs = costsAsync.value!.where((item) => item.unitId == unitId).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        AppSectionHeader(
          title: unit.name,
          subtitle: '${unit.unitType.label} • ${unit.status.label}',
          action: Wrap(
            spacing: 8,
            children: [
              FilledButton(
                onPressed: () => context.go('/tickets/new'),
                child: const Text('Create ticket'),
              ),
              FilledButton.tonal(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Move-in and move-out report generation is coming in the Supabase version.')),
                ),
                child: const Text('Create report'),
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
                Text('Notes', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(unit.notes),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Current tenants'),
        const SizedBox(height: 12),
        if (tenants.isEmpty)
          const AppEmptyState(
            title: 'No tenant assigned',
            message: 'Assign a tenant when this unit becomes occupied.',
          )
        else
          ...tenants.map((tenant) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(tenant.fullName),
                subtitle: Text(tenant.tenantType.label),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/tenants/${tenant.id}'),
              )),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Open tickets'),
        const SizedBox(height: 12),
        ...tickets.map((ticket) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TicketCard(
                ticket: ticket,
                location: unit.name,
                tenantName: tenants.where((item) => item.id == ticket.tenantId).firstOrNull?.fullName,
                onTap: () => context.go('/tickets/${ticket.id}'),
              ),
            )),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Documents'),
        const SizedBox(height: 12),
        ...docs.map((doc) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DocumentCard(document: doc),
            )),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Costs'),
        const SizedBox(height: 12),
        ...costs.map((cost) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CostCard(cost: cost),
            )),
      ],
    );
  }
}
