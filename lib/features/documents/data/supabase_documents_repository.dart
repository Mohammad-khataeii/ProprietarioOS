import 'package:casaadmin_torino/core/supabase/supabase_mappers.dart';
import 'package:casaadmin_torino/core/supabase/supabase_tables.dart';
import 'package:casaadmin_torino/features/documents/data/documents_repository.dart';
import 'package:casaadmin_torino/features/documents/domain/document_record.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseDocumentsRepository implements DocumentsRepository {
  const SupabaseDocumentsRepository(this.client);

  final SupabaseClient client;

  @override
  Future<List<DocumentRecord>> getDocuments() => _query();

  @override
  Future<List<DocumentRecord>> getDocumentsForProperty(String propertyId) =>
      _query(column: 'property_id', value: propertyId);

  @override
  Future<List<DocumentRecord>> getDocumentsForTenant(String tenantId) =>
      _query(column: 'tenant_id', value: tenantId);

  @override
  Future<List<DocumentRecord>> getDocumentsForUnit(String unitId) =>
      _query(column: 'unit_id', value: unitId);

  @override
  Future<List<DocumentRecord>> getExpiringDocuments() async {
    final rows = await client
        .from(SupabaseTables.documents)
        .select()
        .gte('expiry_date', DateTime.now().toIso8601String())
        .lte('expiry_date', DateTime.now().add(const Duration(days: 30)).toIso8601String());
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  Future<List<DocumentRecord>> _query({String? column, String? value}) async {
    final query = client.from(SupabaseTables.documents).select();
    final rows = column == null ? await query : await query.eq(column, value!);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  DocumentRecord _fromRow(Map<String, dynamic> row) => DocumentRecord(
        id: row['id'] as String,
        landlordId: row['landlord_id'] as String,
        propertyId: row['property_id'] as String?,
        unitId: row['unit_id'] as String?,
        tenantId: row['tenant_id'] as String?,
        title: row['title'] as String,
        documentType: DocumentTypeDb.fromDb(row['document_type'] as String?),
        status: DocumentStatusDb.fromDb(row['status'] as String?),
        expiryDate: row['expiry_date'] == null ? null : DateTime.parse(row['expiry_date'] as String),
        fileUrl: row['file_url'] as String?,
        notes: (row['notes'] as String?) ?? '',
        createdAt: DateTime.parse(row['created_at'] as String),
        updatedAt: DateTime.parse(row['updated_at'] as String),
      );
}
