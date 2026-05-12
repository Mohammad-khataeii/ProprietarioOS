import 'package:casaadmin_torino/core/supabase/supabase_mappers.dart';
import 'package:casaadmin_torino/core/supabase/supabase_tables.dart';
import 'package:casaadmin_torino/core/utils/iterable_extensions.dart';
import 'package:casaadmin_torino/features/properties/data/properties_repository.dart';
import 'package:casaadmin_torino/features/properties/domain/property.dart';
import 'package:casaadmin_torino/features/properties/domain/rental_unit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabasePropertiesRepository implements PropertiesRepository {
  const SupabasePropertiesRepository(this.client);

  final SupabaseClient client;

  @override
  Future<Property?> getPropertyById(String id) async {
    final rows = await client.from(SupabaseTables.properties).select().eq('id', id).limit(1);
    return (rows as List).cast<Map<String, dynamic>>().map(_propertyFromRow).firstOrNull;
  }

  @override
  Future<List<Property>> getProperties() async {
    final rows = await client
        .from(SupabaseTables.properties)
        .select()
        .order('created_at', ascending: false);
    return (rows as List).cast<Map<String, dynamic>>().map(_propertyFromRow).toList();
  }

  @override
  Future<RentalUnit?> getUnitById(String id) async {
    final rows = await client.from(SupabaseTables.rentalUnits).select().eq('id', id).limit(1);
    return (rows as List).cast<Map<String, dynamic>>().map(_unitFromRow).firstOrNull;
  }

  @override
  Future<List<RentalUnit>> getUnitsForProperty(String propertyId) async {
    final rows = await client
        .from(SupabaseTables.rentalUnits)
        .select()
        .eq('property_id', propertyId)
        .order('name');
    return (rows as List).cast<Map<String, dynamic>>().map(_unitFromRow).toList();
  }

  Property _propertyFromRow(Map<String, dynamic> row) => Property(
        id: row['id'] as String,
        landlordId: row['landlord_id'] as String,
        name: row['name'] as String,
        addressLine1: row['address_line1'] as String,
        addressLine2: row['address_line2'] as String?,
        district: row['district'] as String?,
        city: (row['city'] as String?) ?? 'Torino',
        postalCode: (row['postal_code'] as String?) ?? '',
        country: (row['country'] as String?) ?? 'Italy',
        propertyType: PropertyTypeDb.fromDb(row['property_type'] as String?),
        notes: (row['notes'] as String?) ?? '',
        unitCount: (row['unit_count'] as int?) ?? 0,
        activeTenantCount: (row['active_tenant_count'] as int?) ?? 0,
        openTicketCount: (row['open_ticket_count'] as int?) ?? 0,
        urgentTicketCount: (row['urgent_ticket_count'] as int?) ?? 0,
        createdAt: DateTime.parse(row['created_at'] as String),
        updatedAt: DateTime.parse(row['updated_at'] as String),
      );

  RentalUnit _unitFromRow(Map<String, dynamic> row) => RentalUnit(
        id: row['id'] as String,
        propertyId: row['property_id'] as String,
        name: row['name'] as String,
        floor: row['floor'] as String?,
        internalCode: row['internal_code'] as String?,
        unitType: UnitTypeDb.fromDb(row['unit_type'] as String?),
        sizeSqm: (row['size_sqm'] as num?)?.toDouble(),
        bedroomCount: row['bedroom_count'] as int?,
        bathroomCount: row['bathroom_count'] as int?,
        status: UnitStatusDb.fromDb(row['status'] as String?),
        currentTenantIds: ((row['current_tenant_ids'] as List?) ?? const [])
            .map((item) => item.toString())
            .toList(),
        notes: (row['notes'] as String?) ?? '',
        createdAt: DateTime.parse(row['created_at'] as String),
        updatedAt: DateTime.parse(row['updated_at'] as String),
      );
}
