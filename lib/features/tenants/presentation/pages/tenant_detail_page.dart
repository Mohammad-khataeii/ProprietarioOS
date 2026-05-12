import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/core/utils/money_formatters.dart';
import 'package:casaadmin_torino/features/activity/presentation/providers/activity_providers.dart';
import 'package:casaadmin_torino/features/activity/presentation/widgets/activity_list.dart';
import 'package:casaadmin_torino/features/documents/presentation/providers/documents_providers.dart';
import 'package:casaadmin_torino/features/documents/presentation/widgets/document_card.dart';
import 'package:casaadmin_torino/features/tenants/presentation/providers/tenants_providers.dart';
import 'package:casaadmin_torino/features/tenants/presentation/widgets/tenant_document_status_panel.dart';
import 'package:casaadmin_torino/features/tickets/presentation/providers/tickets_providers.dart';
import 'package:casaadmin_torino/features/tickets/presentation/widgets/ticket_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TenantDetailPage extends ConsumerWidget {
  const TenantDetailPage({super.key, required this.tenantId});

  final String tenantId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tenantAsync = ref.watch(tenantByIdProvider(tenantId));
    final ticketsAsync = ref.watch(ticketsProvider);
    final documentsAsync = ref.watch(documentsProvider);
    final activityAsync = ref.watch(recentActivityProvider);

    if ([tenantAsync, ticketsAsync, documentsAsync, activityAsync].any((item) => item.isLoading)) {
      return const AppLoadingState();
    }
    if ([tenantAsync, ticketsAsync, documentsAsync, activityAsync].any((item) => item.hasError)) {
      return const AppErrorState(message: 'Could not load tenant detail.');
    }

    final tenant = tenantAsync.valueOrNull;
    if (tenant == null) {
      return const AppEmptyState(
        title: 'Tenant not found',
        message: 'This tenant record could not be found.',
      );
    }
    final tickets = ticketsAsync.value!.where((item) => item.tenantId == tenantId).toList();
    final documents = documentsAsync.value!.where((item) => item.tenantId == tenantId).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        AppSectionHeader(
          title: tenant.fullName,
          subtitle: '${tenant.tenantType.label} • ${tenant.nationality ?? 'Profile pending'}',
          action: Wrap(
            spacing: 8,
            children: [
              FilledButton.tonal(
                onPressed: () => context.go('/assistant'),
                child: const Text('Draft tenant message'),
              ),
              FilledButton(
                onPressed: () => context.go('/tickets/new'),
                child: const Text('Create ticket'),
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
                Text('Contact and lease', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                if (tenant.email != null) Text(tenant.email!),
                if (tenant.phone != null) Text(tenant.phone!),
                if (tenant.leaseStartDate != null) Text('Lease start ${DateFormatters.longDate(tenant.leaseStartDate)}'),
                if (tenant.leaseEndDate != null) Text('Lease end ${DateFormatters.longDate(tenant.leaseEndDate)}'),
                const SizedBox(height: 8),
                Text('Deposit ${MoneyFormatters.eur(tenant.depositAmount)}'),
                Text('Monthly rent ${MoneyFormatters.eur(tenant.monthlyRentAmount)}'),
                if (tenant.residencePermitExpiryDate != null) ...[
                  const SizedBox(height: 8),
                  Text('Residence permit date needs review: ${DateFormatters.longDate(tenant.residencePermitExpiryDate)}'),
                ],
                const SizedBox(height: 8),
                Text(tenant.notes),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        TenantDocumentStatusPanel(tenant: tenant),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Related tickets'),
        const SizedBox(height: 12),
        ...tickets.map((ticket) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TicketCard(
                ticket: ticket,
                location: ticket.propertyId,
                tenantName: tenant.fullName,
                onTap: () => context.go('/tickets/${ticket.id}'),
              ),
            )),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Documents'),
        const SizedBox(height: 12),
          ...documents.map((doc) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: DocumentCard(document: doc),
              )),
        const SizedBox(height: 16),
        const AppSectionHeader(title: 'Activity'),
        const SizedBox(height: 12),
        ActivityList(items: activityAsync.value!.take(5).toList()),
      ],
    );
  }
}
