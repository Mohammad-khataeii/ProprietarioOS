import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/features/tenants/data/tenants_repository.dart';
import 'package:casaadmin_torino/features/tenants/domain/tenant.dart';

class MockTenantsRepository implements TenantsRepository {
  const MockTenantsRepository(this.database);

  final MockDatabase database;

  @override
  Future<Tenant?> getTenantById(String id) async =>
      database.tenants.where((item) => item.id == id).firstOrNull;

  @override
  Future<List<Tenant>> getTenants() async => database.tenants;

  @override
  Future<List<Tenant>> getTenantsForProperty(String propertyId) async {
    final unitIds = database.units
        .where((unit) => unit.propertyId == propertyId)
        .map((unit) => unit.id)
        .toSet();
    return database.tenants.where((item) => unitIds.contains(item.unitId)).toList();
  }

  @override
  Future<List<Tenant>> getTenantsForUnit(String unitId) async =>
      database.tenants.where((item) => item.unitId == unitId).toList();
}
