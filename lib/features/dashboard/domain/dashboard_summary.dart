import 'package:casaadmin_torino/features/activity/domain/activity_log_entry.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';

class DashboardSummary {
  const DashboardSummary({
    required this.totalProperties,
    required this.totalUnits,
    required this.activeTenants,
    required this.openTickets,
    required this.urgentTickets,
    required this.ticketsNeedingAttention,
    required this.heatingUrgentTickets,
    required this.documentsExpiringSoon,
    required this.tenantsWithMissingDocuments,
    required this.depositDisputes,
    required this.unpaidRentItems,
    required this.thisMonthRepairCosts,
    required this.upcomingLeaseEndings,
    required this.pendingFormalDrafts,
    required this.urgentTicketsList,
    required this.recentActivity,
    required this.upcomingDeadlines,
  });

  final int totalProperties;
  final int totalUnits;
  final int activeTenants;
  final int openTickets;
  final int urgentTickets;
  final int ticketsNeedingAttention;
  final int heatingUrgentTickets;
  final int documentsExpiringSoon;
  final int tenantsWithMissingDocuments;
  final int depositDisputes;
  final int unpaidRentItems;
  final double thisMonthRepairCosts;
  final int upcomingLeaseEndings;
  final int pendingFormalDrafts;
  final List<MaintenanceTicket> urgentTicketsList;
  final List<ActivityLogEntry> recentActivity;
  final List<MaintenanceTicket> upcomingDeadlines;
}
