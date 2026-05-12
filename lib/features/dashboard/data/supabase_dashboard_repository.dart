import 'package:casaadmin_torino/core/supabase/supabase_tables.dart';
import 'package:casaadmin_torino/features/activity/domain/activity_log_entry.dart';
import 'package:casaadmin_torino/features/dashboard/data/dashboard_repository.dart';
import 'package:casaadmin_torino/features/dashboard/domain/dashboard_summary.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseDashboardRepository implements DashboardRepository {
  const SupabaseDashboardRepository(this.client);

  final SupabaseClient client;

  @override
  Future<DashboardSummary> getSummary() async {
    final properties = await client.from(SupabaseTables.properties).select('id');
    final units = await client.from(SupabaseTables.rentalUnits).select('id');
    final tenants = await client.from(SupabaseTables.tenants).select('id,status');
    final tickets = await client.from(SupabaseTables.maintenanceTickets).select();
    final documents = await client.from(SupabaseTables.documents).select('id,expiry_date,status');
    final costs = await client.from(SupabaseTables.costRecords).select('amount,category,payment_status,date');
    final drafts = await client.from(SupabaseTables.aiDrafts).select('id,draft_type');
    final activityRows = await client
        .from(SupabaseTables.activityLog)
        .select()
        .order('created_at', ascending: false)
        .limit(6);

    final ticketItems = (tickets as List)
        .cast<Map<String, dynamic>>()
        .map(
          (row) => MaintenanceTicket(
            id: row['id'] as String,
            landlordId: row['landlord_id'] as String,
            propertyId: row['property_id'] as String,
            title: row['title'] as String,
            description: row['description'] as String,
            category: TicketCategory.other,
            priority: TicketPriority.medium,
            status: TicketStatus.newTicket,
            source: TicketSource.manual,
            reportedAt: DateTime.parse((row['reported_at'] ?? row['created_at']) as String),
            dueDate: row['due_date'] == null ? null : DateTime.parse(row['due_date'] as String),
            riskFlags: const [],
            attachmentCount: (row['attachment_count'] as int?) ?? 0,
            createdAt: DateTime.parse(row['created_at'] as String),
            updatedAt: DateTime.parse(row['updated_at'] as String),
          ),
        )
        .toList();

    final now = DateTime.now();
    final thisMonthRepairCosts = (costs as List).fold<double>(0, (total, raw) {
      final row = raw as Map<String, dynamic>;
      final date = DateTime.parse(row['date'] as String);
      if (date.month == now.month &&
          date.year == now.year &&
          (row['category'] as String?) == 'repair') {
        return total + ((row['amount'] as num?)?.toDouble() ?? 0);
      }
      return total;
    });

    return DashboardSummary(
      totalProperties: (properties as List).length,
      totalUnits: (units as List).length,
      activeTenants: (tenants as List)
          .where((item) => (item as Map<String, dynamic>)['status'] == 'active')
          .length,
      openTickets: ticketItems.where((item) => !item.isClosed).length,
      urgentTickets: ticketItems.where((item) => item.isUrgent).length,
      ticketsNeedingAttention: ticketItems.where((item) => item.needsAttention).length,
      heatingUrgentTickets: 0,
      documentsExpiringSoon: (documents as List).where((item) {
        final expiry = (item as Map<String, dynamic>)['expiry_date'] as String?;
        if (expiry == null) return false;
        final date = DateTime.parse(expiry);
        return date.isAfter(now) && date.isBefore(now.add(const Duration(days: 30)));
      }).length,
      tenantsWithMissingDocuments: 0,
      depositDisputes: 0,
      unpaidRentItems: 0,
      thisMonthRepairCosts: thisMonthRepairCosts,
      upcomingLeaseEndings: 0,
      pendingFormalDrafts: (drafts as List).where((item) {
        final type = (item as Map<String, dynamic>)['draft_type'] as String? ?? '';
        return type.contains('pec') || type.contains('registered') || type.contains('formal');
      }).length,
      urgentTicketsList: ticketItems.take(4).toList(),
      recentActivity: (activityRows as List).cast<Map<String, dynamic>>().map(
        (row) => ActivityLogEntry(
          id: row['id'] as String,
          landlordId: row['landlord_id'] as String,
          entityType: EntityType.system,
          entityId: (row['entity_id'] as String?) ?? '',
          actionType: ActionType.updated,
          title: row['title'] as String,
          description: (row['description'] as String?) ?? '',
          createdByName: (row['created_by_name'] as String?) ?? 'System',
          createdAt: DateTime.parse(row['created_at'] as String),
        ),
      ).toList(),
      upcomingDeadlines: ticketItems.where((item) => item.dueDate != null).toList(),
    );
  }
}
