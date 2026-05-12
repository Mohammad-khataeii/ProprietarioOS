import 'package:casaadmin_torino/features/activity/domain/activity_log_entry.dart';

abstract class ActivityRepository {
  Future<List<ActivityLogEntry>> getRecentActivity();
  Future<List<ActivityLogEntry>> getActivityForEntity(
    EntityType entityType,
    String entityId,
  );
}
