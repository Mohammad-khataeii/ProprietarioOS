import 'package:casaadmin_torino/features/tenants/domain/tenant.dart';

abstract class TenantsRepository {
  Future<List<Tenant>> getTenants();
  Future<Tenant?> getTenantById(String id);
  Future<List<Tenant>> getTenantsForUnit(String unitId);
  Future<List<Tenant>> getTenantsForProperty(String propertyId);
}
