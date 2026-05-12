import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/features/activity/data/activity_repository.dart';
import 'package:casaadmin_torino/features/activity/domain/activity_log_entry.dart';

class MockActivityRepository implements ActivityRepository {
  const MockActivityRepository(this.database);

  final MockDatabase database;

  @override
  Future<List<ActivityLogEntry>> getActivityForEntity(
    EntityType entityType,
    String entityId,
  ) async {
    return database.activities
        .where((item) => item.entityType == entityType && item.entityId == entityId)
        .toList();
  }

  @override
  Future<List<ActivityLogEntry>> getRecentActivity() async => database.activities;
}
