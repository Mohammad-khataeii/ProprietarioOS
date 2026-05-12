import 'package:casaadmin_torino/core/supabase/supabase_mappers.dart';
import 'package:casaadmin_torino/core/supabase/supabase_tables.dart';
import 'package:casaadmin_torino/features/activity/data/activity_repository.dart';
import 'package:casaadmin_torino/features/activity/domain/activity_log_entry.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseActivityRepository implements ActivityRepository {
  const SupabaseActivityRepository(this.client);

  final SupabaseClient client;

  @override
  Future<List<ActivityLogEntry>> getActivityForEntity(
    EntityType entityType,
    String entityId,
  ) async {
    final rows = await client
        .from(SupabaseTables.activityLog)
        .select()
        .eq('entity_type', entityType.toDb())
        .eq('entity_id', entityId)
        .order('created_at', ascending: false);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  @override
  Future<List<ActivityLogEntry>> getRecentActivity() async {
    final rows = await client
        .from(SupabaseTables.activityLog)
        .select()
        .order('created_at', ascending: false)
        .limit(20);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  ActivityLogEntry _fromRow(Map<String, dynamic> row) => ActivityLogEntry(
        id: row['id'] as String,
        landlordId: row['landlord_id'] as String,
        entityType: EntityTypeDb.fromDb(row['entity_type'] as String?),
        entityId: (row['entity_id'] as String?) ?? '',
        actionType: ActionTypeDb.fromDb(row['action_type'] as String?),
        title: row['title'] as String,
        description: (row['description'] as String?) ?? '',
        createdByName: (row['created_by_name'] as String?) ?? 'System',
        createdAt: DateTime.parse(row['created_at'] as String),
      );
}
