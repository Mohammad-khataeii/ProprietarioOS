import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/app/widgets/search_filter_bar.dart';
import 'package:casaadmin_torino/features/tenants/presentation/providers/tenants_providers.dart';
import 'package:casaadmin_torino/features/tenants/presentation/widgets/tenant_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TenantsPage extends ConsumerStatefulWidget {
  const TenantsPage({super.key});

  @override
  ConsumerState<TenantsPage> createState() => _TenantsPageState();
}

class _TenantsPageState extends ConsumerState<TenantsPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final tenantsAsync = ref.watch(tenantsProvider);
    if (tenantsAsync.isLoading) {
      return const AppLoadingState();
    }
    if (tenantsAsync.hasError) {
      return const AppErrorState(message: 'Could not load tenants.');
    }

    final tenants = tenantsAsync.value!
        .where((tenant) => ('${tenant.fullName} ${tenant.nationality ?? ''} ${tenant.tenantType.label}')
            .toLowerCase()
            .contains(query.toLowerCase()))
        .toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        AppSectionHeader(
          title: 'Tenants',
          subtitle: 'Review lease endings, missing documents, and key communication history.',
          action: FilledButton.tonal(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Add tenant flow can be added next.')),
            ),
            child: const Text('Add tenant'),
          ),
        ),
        const SizedBox(height: 16),
        SearchFilterBar(
          hintText: 'Search by tenant, nationality, or type',
          onChanged: (value) => setState(() => query = value),
        ),
        const SizedBox(height: 16),
        if (tenants.isEmpty)
          const AppEmptyState(
            title: 'No tenants found',
            message: 'Add tenant records to track leases, deposits, and document deadlines cleanly.',
          )
        else
          ...tenants.map((tenant) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TenantCard(
                  tenant: tenant,
                  locationLabel: tenant.unitId ?? 'No unit assigned',
                  onTap: () => context.go('/tenants/${tenant.id}'),
                ),
              )),
      ],
    );
  }
}
