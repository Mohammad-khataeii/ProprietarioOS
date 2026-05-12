import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/core/models/app_exception.dart';
import 'package:casaadmin_torino/features/tickets/data/tickets_repository.dart';
import 'package:casaadmin_torino/features/tickets/domain/create_ticket_input.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:uuid/uuid.dart';

class MockTicketsRepository implements TicketsRepository {
  MockTicketsRepository(this.database) : _uuid = const Uuid();

  final MockDatabase database;
  final Uuid _uuid;

  @override
  Future<MaintenanceTicket> createTicket(CreateTicketInput input) async {
    final now = DateTime.now();
    final ticket = MaintenanceTicket(
      id: _uuid.v4(),
      landlordId: input.landlordId,
      propertyId: input.propertyId,
      unitId: input.unitId,
      tenantId: input.tenantId,
      title: input.title,
      description: input.description,
      category: input.category,
      priority: input.priority,
      status: TicketStatus.newTicket,
      source: input.source,
      reportedAt: now,
      dueDate: input.dueDate,
      estimatedCost: input.estimatedCost,
      nextAction: 'Review report and assign next step.',
      riskFlags: input.riskFlags,
      attachmentCount: 0,
      createdAt: now,
      updatedAt: now,
    );
    database.tickets.insert(0, ticket);
    return ticket;
  }

  @override
  Future<MaintenanceTicket?> getTicketById(String id) async =>
      database.tickets.where((item) => item.id == id).firstOrNull;

  @override
  Future<List<MaintenanceTicket>> getTickets() async => database.tickets;

  @override
  Future<List<MaintenanceTicket>> getTicketsForProperty(String propertyId) async =>
      database.tickets.where((item) => item.propertyId == propertyId).toList();

  @override
  Future<List<MaintenanceTicket>> getTicketsForTenant(String tenantId) async =>
      database.tickets.where((item) => item.tenantId == tenantId).toList();

  @override
  Future<List<MaintenanceTicket>> getTicketsForUnit(String unitId) async =>
      database.tickets.where((item) => item.unitId == unitId).toList();

  @override
  Future<MaintenanceTicket> updateTicketStatus(
    String ticketId,
    TicketStatus status,
  ) async {
    final index = database.tickets.indexWhere((item) => item.id == ticketId);
    if (index < 0) {
      throw AppException('Ticket $ticketId not found.');
    }
    final updated = database.tickets[index].copyWith(
      status: status,
      resolvedAt: status == TicketStatus.resolved ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );
    database.tickets[index] = updated;
    return updated;
  }
}
