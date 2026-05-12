import 'package:casaadmin_torino/features/tickets/domain/create_ticket_input.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';

abstract class TicketsRepository {
  Future<List<MaintenanceTicket>> getTickets();
  Future<MaintenanceTicket?> getTicketById(String id);
  Future<List<MaintenanceTicket>> getTicketsForProperty(String propertyId);
  Future<List<MaintenanceTicket>> getTicketsForUnit(String unitId);
  Future<List<MaintenanceTicket>> getTicketsForTenant(String tenantId);
  Future<MaintenanceTicket> createTicket(CreateTicketInput input);
  Future<MaintenanceTicket> updateTicketStatus(String ticketId, TicketStatus status);
}
