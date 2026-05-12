import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tenantsProvider = FutureProvider(
  (ref) => ref.watch(tenantsRepositoryProvider).getTenants(),
);

final tenantByIdProvider = FutureProvider.family(
  (ref, String tenantId) => ref.watch(tenantsRepositoryProvider).getTenantById(tenantId),
);

final tenantsForUnitProvider = FutureProvider.family(
  (ref, String unitId) => ref.watch(tenantsRepositoryProvider).getTenantsForUnit(unitId),
);

final tenantsForPropertyProvider = FutureProvider.family(
  (ref, String propertyId) =>
      ref.watch(tenantsRepositoryProvider).getTenantsForProperty(propertyId),
);
