import 'package:casaadmin_torino/core/models/app_exception.dart';
import 'package:casaadmin_torino/core/supabase/supabase_mappers.dart';
import 'package:casaadmin_torino/core/supabase/supabase_tables.dart';
import 'package:casaadmin_torino/core/utils/iterable_extensions.dart';
import 'package:casaadmin_torino/features/tickets/data/tickets_repository.dart';
import 'package:casaadmin_torino/features/tickets/domain/create_ticket_input.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseTicketsRepository implements TicketsRepository {
  const SupabaseTicketsRepository(this.client);

  final SupabaseClient client;

  @override
  Future<MaintenanceTicket> createTicket(CreateTicketInput input) async {
    final response = await client
        .from(SupabaseTables.maintenanceTickets)
        .insert({
          'landlord_id': input.landlordId,
          'property_id': input.propertyId,
          'unit_id': input.unitId,
          'tenant_id': input.tenantId,
          'title': input.title,
          'description': input.description,
          'category': input.category.toDb(),
          'priority': input.priority.toDb(),
          'status': TicketStatus.newTicket.toDb(),
          'source': input.source.toDb(),
          'due_date': input.dueDate?.toIso8601String(),
          'estimated_cost': input.estimatedCost,
          'risk_flags': input.riskFlags.map((item) => item.toDb()).toList(),
        })
        .select()
        .single();
    return _fromRow(response);
  }

  @override
  Future<MaintenanceTicket?> getTicketById(String id) async {
    final rows = await client.from(SupabaseTables.maintenanceTickets).select().eq('id', id).limit(1);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).firstOrNull;
  }

  @override
  Future<List<MaintenanceTicket>> getTickets() async {
    final rows = await client
        .from(SupabaseTables.maintenanceTickets)
        .select()
        .order('reported_at', ascending: false);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  @override
  Future<List<MaintenanceTicket>> getTicketsForProperty(String propertyId) async {
    final rows = await client
        .from(SupabaseTables.maintenanceTickets)
        .select()
        .eq('property_id', propertyId);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  @override
  Future<List<MaintenanceTicket>> getTicketsForTenant(String tenantId) async {
    final rows = await client
        .from(SupabaseTables.maintenanceTickets)
        .select()
        .eq('tenant_id', tenantId);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  @override
  Future<List<MaintenanceTicket>> getTicketsForUnit(String unitId) async {
    final rows = await client
        .from(SupabaseTables.maintenanceTickets)
        .select()
        .eq('unit_id', unitId);
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  @override
  Future<MaintenanceTicket> updateTicketStatus(String ticketId, TicketStatus status) async {
    final rows = await client
        .from(SupabaseTables.maintenanceTickets)
        .update({
          'status': status.toDb(),
          'resolved_at': status == TicketStatus.resolved ? DateTime.now().toIso8601String() : null,
          'updated_at': DateTime.now().toIso8601String(),
        })
        .eq('id', ticketId)
        .select();

    final record = (rows as List).cast<Map<String, dynamic>>().map(_fromRow).firstOrNull;
    if (record == null) {
      throw AppException('Ticket $ticketId not found.');
    }
    return record;
  }

  MaintenanceTicket _fromRow(Map<String, dynamic> row) => MaintenanceTicket(
        id: row['id'] as String,
        landlordId: row['landlord_id'] as String,
        propertyId: row['property_id'] as String,
        unitId: row['unit_id'] as String?,
        tenantId: row['tenant_id'] as String?,
        title: row['title'] as String,
        description: row['description'] as String,
        category: TicketCategoryDb.fromDb(row['category'] as String?),
        priority: TicketPriorityDb.fromDb(row['priority'] as String?),
        status: TicketStatusDb.fromDb(row['status'] as String?),
        source: TicketSourceDb.fromDb(row['source'] as String?),
        reportedAt: DateTime.parse((row['reported_at'] ?? row['created_at']) as String),
        dueDate: row['due_date'] == null ? null : DateTime.parse(row['due_date'] as String),
        resolvedAt: row['resolved_at'] == null ? null : DateTime.parse(row['resolved_at'] as String),
        estimatedCost: (row['estimated_cost'] as num?)?.toDouble(),
        actualCost: (row['actual_cost'] as num?)?.toDouble(),
        contractorName: row['contractor_name'] as String?,
        contractorPhone: row['contractor_phone'] as String?,
        nextAction: row['next_action'] as String?,
        riskFlags: ((row['risk_flags'] as List?) ?? const [])
            .map((value) => TicketRiskFlagDb.fromDb(value.toString()))
            .toList(),
        attachmentCount: (row['attachment_count'] as int?) ?? 0,
        createdAt: DateTime.parse(row['created_at'] as String),
        updatedAt: DateTime.parse(row['updated_at'] as String),
      );
}
