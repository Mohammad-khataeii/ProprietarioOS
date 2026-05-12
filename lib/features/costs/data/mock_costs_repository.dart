import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/features/costs/data/costs_repository.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_record.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_summary.dart';

class MockCostsRepository implements CostsRepository {
  const MockCostsRepository(this.database);

  final MockDatabase database;

  @override
  Future<List<CostRecord>> getCosts() async => database.costs;

  @override
  Future<List<CostRecord>> getCostsForProperty(String propertyId) async =>
      database.costs.where((item) => item.propertyId == propertyId).toList();

  @override
  Future<List<CostRecord>> getCostsForTicket(String ticketId) async =>
      database.costs.where((item) => item.ticketId == ticketId).toList();

  @override
  Future<List<CostRecord>> getCostsForUnit(String unitId) async =>
      database.costs.where((item) => item.unitId == unitId).toList();

  @override
  Future<CostSummary> getCostSummary() async {
    final now = DateTime.now();
    double sum(Iterable<CostRecord> items) =>
        items.fold(0, (total, item) => total + item.amount);

    return CostSummary(
      totalThisMonth: sum(
        database.costs.where(
          (item) => item.date.month == now.month && item.date.year == now.year,
        ),
      ),
      totalUnpaid: sum(
        database.costs.where((item) => item.paymentStatus == PaymentStatus.unpaid),
      ),
      totalDisputed: sum(
        database.costs
            .where((item) => item.paymentStatus == PaymentStatus.disputed),
      ),
      totalPaid: sum(
        database.costs.where((item) => item.paymentStatus == PaymentStatus.paid),
      ),
      repairTotal: sum(
        database.costs.where((item) => item.category == CostCategory.repair),
      ),
      maintenanceTotal: sum(
        database.costs.where((item) => item.category == CostCategory.maintenance),
      ),
      condominiumTotal: sum(
        database.costs.where((item) => item.category == CostCategory.condominium),
      ),
    );
  }
}
