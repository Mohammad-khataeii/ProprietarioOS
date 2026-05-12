import 'package:casaadmin_torino/features/dashboard/domain/dashboard_summary.dart';

abstract class DashboardRepository {
  Future<DashboardSummary> getSummary();
}
