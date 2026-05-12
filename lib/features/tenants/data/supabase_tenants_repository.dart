import 'package:casaadmin_torino/core/supabase/supabase_mappers.dart';
import 'package:casaadmin_torino/core/supabase/supabase_tables.dart';
import 'package:casaadmin_torino/core/utils/iterable_extensions.dart';
import 'package:casaadmin_torino/features/tenants/data/tenants_repository.dart';
import 'package:casaadmin_torino/features/tenants/domain/tenant.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseTenantsRepository implements TenantsRepository {
  const SupabaseTenantsRepository(this.client);

  final SupabaseClient client;

  @override
  Future<Tenant?> getTenantById(String id) async {
    final rows = await client.from(SupabaseTables.tenants).select().eq('id', id).limit(1);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).firstOrNull;
  }

  @override
  Future<List<Tenant>> getTenants() async {
    final rows = await client.from(SupabaseTables.tenants).select().order('full_name');
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  @override
  Future<List<Tenant>> getTenantsForProperty(String propertyId) async {
    final leases = await client.from(SupabaseTables.leases).select('tenant_id').eq('property_id', propertyId);
    final ids = (leases as List).map((row) => (row as Map<String, dynamic>)['tenant_id'] as String).toSet();
    if (ids.isEmpty) return [];
    final rows = await client.from(SupabaseTables.tenants).select().inFilter('id', ids.toList());
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  @override
  Future<List<Tenant>> getTenantsForUnit(String unitId) async {
    final leases = await client.from(SupabaseTables.leases).select('tenant_id').eq('unit_id', unitId);
    final ids = (leases as List).map((row) => (row as Map<String, dynamic>)['tenant_id'] as String).toSet();
    if (ids.isEmpty) return [];
    final rows = await client.from(SupabaseTables.tenants).select().inFilter('id', ids.toList());
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  Tenant _fromRow(Map<String, dynamic> row) => Tenant(
        id: row['id'] as String,
        landlordId: row['landlord_id'] as String,
        fullName: row['full_name'] as String,
        email: row['email'] as String?,
        phone: row['phone'] as String?,
        preferredLanguage: (row['preferred_language'] as String?) ?? 'en',
        nationality: row['nationality'] as String?,
        tenantType: TenantTypeDb.fromDb(row['tenant_type'] as String?),
        leaseStartDate: row['lease_start_date'] == null ? null : DateTime.parse(row['lease_start_date'] as String),
        leaseEndDate: row['lease_end_date'] == null ? null : DateTime.parse(row['lease_end_date'] as String),
        status: TenantStatusDb.fromDb(row['status'] as String?),
        emergencyContactName: row['emergency_contact_name'] as String?,
        emergencyContactPhone: row['emergency_contact_phone'] as String?,
        hasTaxCode: (row['has_tax_code'] as bool?) ?? false,
        hasIdDocument: (row['has_id_document'] as bool?) ?? false,
        hasResidencePermit: (row['has_residence_permit'] as bool?) ?? false,
        residencePermitExpiryDate: row['residence_permit_expiry_date'] == null
            ? null
            : DateTime.parse(row['residence_permit_expiry_date'] as String),
        depositAmount: (row['deposit_amount'] as num?)?.toDouble(),
        monthlyRentAmount: (row['monthly_rent_amount'] as num?)?.toDouble(),
        notes: (row['notes'] as String?) ?? '',
        createdAt: DateTime.parse(row['created_at'] as String),
        updatedAt: DateTime.parse(row['updated_at'] as String),
        unitId: row['unit_id'] as String?,
      );
}
