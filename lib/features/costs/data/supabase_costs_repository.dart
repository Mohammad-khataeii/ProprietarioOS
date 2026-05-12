import 'package:casaadmin_torino/core/supabase/supabase_mappers.dart';
import 'package:casaadmin_torino/core/supabase/supabase_tables.dart';
import 'package:casaadmin_torino/features/costs/data/costs_repository.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_record.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_summary.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseCostsRepository implements CostsRepository {
  const SupabaseCostsRepository(this.client);

  final SupabaseClient client;

  @override
  Future<List<CostRecord>> getCosts() => _query();

  @override
  Future<List<CostRecord>> getCostsForProperty(String propertyId) =>
      _query(column: 'property_id', value: propertyId);

  @override
  Future<List<CostRecord>> getCostsForTicket(String ticketId) =>
      _query(column: 'ticket_id', value: ticketId);

  @override
  Future<List<CostRecord>> getCostsForUnit(String unitId) =>
      _query(column: 'unit_id', value: unitId);

  @override
  Future<CostSummary> getCostSummary() async {
    final costs = await getCosts();
    double sum(Iterable<CostRecord> items) =>
        items.fold(0, (total, item) => total + item.amount);
    final now = DateTime.now();
    return CostSummary(
      totalThisMonth: sum(
        costs.where((item) => item.date.month == now.month && item.date.year == now.year),
      ),
      totalUnpaid: sum(costs.where((item) => item.paymentStatus == PaymentStatus.unpaid)),
      totalDisputed: sum(costs.where((item) => item.paymentStatus == PaymentStatus.disputed)),
      totalPaid: sum(costs.where((item) => item.paymentStatus == PaymentStatus.paid)),
      repairTotal: sum(costs.where((item) => item.category == CostCategory.repair)),
      maintenanceTotal: sum(costs.where((item) => item.category == CostCategory.maintenance)),
      condominiumTotal: sum(costs.where((item) => item.category == CostCategory.condominium)),
    );
  }

  Future<List<CostRecord>> _query({String? column, String? value}) async {
    final baseQuery = client.from(SupabaseTables.costRecords).select();
    final filteredQuery = column == null ? baseQuery : baseQuery.eq(column, value!);
    final rows = await filteredQuery.order('date', ascending: false);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  CostRecord _fromRow(Map<String, dynamic> row) => CostRecord(
        id: row['id'] as String,
        landlordId: row['landlord_id'] as String,
        propertyId: row['property_id'] as String?,
        unitId: row['unit_id'] as String?,
        ticketId: row['ticket_id'] as String?,
        title: row['title'] as String,
        amount: (row['amount'] as num).toDouble(),
        currency: (row['currency'] as String?) ?? 'EUR',
        category: CostCategoryDb.fromDb(row['category'] as String?),
        paidBy: PaidByDb.fromDb(row['paid_by'] as String?),
        paymentStatus: PaymentStatusDb.fromDb(row['payment_status'] as String?),
        date: DateTime.parse(row['date'] as String),
        vendorName: row['vendor_name'] as String?,
        invoiceDocumentId: row['invoice_document_id'] as String?,
        notes: (row['notes'] as String?) ?? '',
        createdAt: DateTime.parse(row['created_at'] as String),
        updatedAt: DateTime.parse(row['updated_at'] as String),
      );
}
