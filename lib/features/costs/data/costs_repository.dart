import 'package:casaadmin_torino/features/costs/domain/cost_record.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_summary.dart';

abstract class CostsRepository {
  Future<List<CostRecord>> getCosts();
  Future<List<CostRecord>> getCostsForProperty(String propertyId);
  Future<List<CostRecord>> getCostsForUnit(String unitId);
  Future<List<CostRecord>> getCostsForTicket(String ticketId);
  Future<CostSummary> getCostSummary();
}
