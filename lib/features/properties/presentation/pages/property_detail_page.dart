import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/features/activity/domain/activity_log_entry.dart';
import 'package:casaadmin_torino/features/activity/presentation/providers/activity_providers.dart';
import 'package:casaadmin_torino/features/activity/presentation/widgets/activity_list.dart';
import 'package:casaadmin_torino/features/costs/presentation/providers/costs_providers.dart';
import 'package:casaadmin_torino/features/costs/presentation/widgets/cost_summary_bar.dart';
import 'package:casaadmin_torino/features/documents/presentation/providers/documents_providers.dart';
import 'package:casaadmin_torino/features/documents/presentation/widgets/document_card.dart';
import 'package:casaadmin_torino/features/properties/presentation/providers/properties_providers.dart';
import 'package:casaadmin_torino/features/properties/presentation/widgets/property_summary_panel.dart';
import 'package:casaadmin_torino/features/properties/presentation/widgets/unit_card.dart';
import 'package:casaadmin_torino/features/tenants/presentation/providers/tenants_providers.dart';
import 'package:casaadmin_torino/features/tickets/presentation/providers/tickets_providers.dart';
import 'package:casaadmin_torino/features/tickets/presentation/widgets/ticket_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PropertyDetailPage extends ConsumerWidget {
  const PropertyDetailPage({super.key, required this.propertyId});

  final String propertyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final propertyAsync = ref.watch(propertyByIdProvider(propertyId));
    final unitsAsync = ref.watch(unitsForPropertyProvider(propertyId));
    final tenantsAsync = ref.watch(tenantsProvider);
    final ticketsAsync = ref.watch(ticketsProvider);
    final documentsAsync = ref.watch(documentsProvider);
    final costsAsync = ref.watch(costSummaryProvider);
    final activityAsync = ref.watch(recentActivityProvider);

    if ([propertyAsync, unitsAsync, tenantsAsync, ticketsAsync, documentsAsync, costsAsync, activityAsync].any((item) => item.isLoading)) {
      return const AppLoadingState();
    }

    if ([propertyAsync, unitsAsync, tenantsAsync, ticketsAsync, documentsAsync, costsAsync, activityAsync].any((item) => item.hasError)) {
      return const AppErrorState(message: 'Could not load property detail.');
    }

    final property = propertyAsync.valueOrNull;
    if (property == null) {
      return const AppEmptyState(
        title: 'Property not found',
        message: 'This property record could not be found.',
      );
    }
    final units = unitsAsync.value!;
    final tenants = tenantsAsync.value!;
    final tickets = ticketsAsync.value!.where((ticket) => ticket.propertyId == propertyId).toList();
    final documents = documentsAsync.value!.where((doc) => doc.propertyId == propertyId).toList();
    final activities = activityAsync.value!
        .where((entry) => entry.entityType == EntityType.property && entry.entityId == propertyId)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        AppSectionHeader(
          title: property.name,
          subtitle: '${property.addressLine1}, ${property.district ?? property.city}',
          action: Wrap(
            spacing: 8,
            children: [
              FilledButton(
                onPressed: () => context.go('/tickets/new'),
                child: const Text('Create ticket'),
              ),
              FilledButton.tonal(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Document upload flow can be added next.')),
                ),
                child: const Text('Add document'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PropertySummaryPanel(property: property),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Units'),
        const SizedBox(height: 12),
        ...units.map((unit) {
          final unitTenants = tenants.where((tenant) => unit.currentTenantIds.contains(tenant.id)).map((e) => e.fullName).toList();
          final unitOpenTickets = tickets.where((ticket) => ticket.unitId == unit.id && !ticket.isClosed).length;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: UnitCard(
              unit: unit,
              tenantNames: unitTenants,
              openTickets: unitOpenTickets,
              onTap: () => context.go('/properties/$propertyId/units/${unit.id}'),
            ),
          );
        }),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Property tickets'),
        const SizedBox(height: 12),
        ...tickets.take(4).map(
          (ticket) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TicketCard(
              ticket: ticket,
              location: property.name,
              tenantName: tenants.where((item) => item.id == ticket.tenantId).firstOrNull?.fullName,
              onTap: () => context.go('/tickets/${ticket.id}'),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Documents'),
        const SizedBox(height: 12),
        ...documents.take(4).map(
          (document) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: DocumentCard(document: document),
          ),
        ),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Cost summary'),
        const SizedBox(height: 12),
        CostSummaryBar(summary: costsAsync.value!),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Recent activity'),
        const SizedBox(height: 12),
        ActivityList(items: activities.isEmpty ? activityAsync.value!.take(4).toList() : activities),
      ],
    );
  }
}
