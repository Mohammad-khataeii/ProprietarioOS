import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/features/dashboard/data/dashboard_repository.dart';
import 'package:casaadmin_torino/features/dashboard/domain/dashboard_summary.dart';
import 'package:casaadmin_torino/features/documents/domain/document_record.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';

class MockDashboardRepository implements DashboardRepository {
  const MockDashboardRepository(this.database);

  final MockDatabase database;

  @override
  Future<DashboardSummary> getSummary() async {
    final openTickets = database.tickets.where((item) => !item.isClosed).toList();
    final urgentTickets = openTickets.where((item) => item.isUrgent).toList();
    final heatingUrgent = urgentTickets
        .where(
          (item) =>
              item.category == TicketCategory.heating ||
              item.riskFlags.contains(TicketRiskFlag.urgentWinterHeating),
        )
        .toList();
    final expiringDocs = database.documents
        .where((item) => item.computedStatus == DocumentStatus.expiringSoon)
        .length;
    final tenantsWithIssues =
        database.tenants.where((item) => item.needsDocumentReview).length;
    final depositDisputes = openTickets
        .where((item) => item.category == TicketCategory.depositDispute)
        .length;
    final unpaidRent = openTickets
        .where((item) => item.category == TicketCategory.rentPayment)
        .length;
    final now = DateTime.now();
    final thisMonthRepairCosts = database.costs
        .where(
          (item) =>
              item.category.name.contains('repair') &&
              item.date.month == now.month &&
              item.date.year == now.year,
        )
        .fold<double>(0, (total, item) => total + item.amount);
    final upcomingLeaseEndings = database.tenants
        .where(
          (item) =>
              item.leaseEndDate != null &&
              item.leaseEndDate!.isBefore(now.add(const Duration(days: 60))) &&
              item.leaseEndDate!.isAfter(now),
        )
        .length;
    final pendingFormalDrafts = database.drafts
        .where(
          (item) => item.draftType.name.contains('pec') ||
              item.draftType.name.contains('registeredLetter') ||
              item.draftType.name.contains('formalNotice'),
        )
        .length;

    return DashboardSummary(
      totalProperties: database.properties.length,
      totalUnits: database.units.length,
      activeTenants: database.tenants.where((item) => item.status.name == 'active').length,
      openTickets: openTickets.length,
      urgentTickets: urgentTickets.length,
      ticketsNeedingAttention: openTickets.where((item) => item.needsAttention).length,
      heatingUrgentTickets: heatingUrgent.length,
      documentsExpiringSoon: expiringDocs,
      tenantsWithMissingDocuments: tenantsWithIssues,
      depositDisputes: depositDisputes,
      unpaidRentItems: unpaidRent,
      thisMonthRepairCosts: thisMonthRepairCosts,
      upcomingLeaseEndings: upcomingLeaseEndings,
      pendingFormalDrafts: pendingFormalDrafts,
      urgentTicketsList: urgentTickets.take(4).toList(),
      recentActivity: database.activities.take(6).toList(),
      upcomingDeadlines: openTickets
          .where((item) => item.dueDate != null)
          .toList()
        ..sort((a, b) => a.dueDate!.compareTo(b.dueDate!)),
    );
  }
}
