import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  MaintenanceTicket buildTicket({
    TicketPriority priority = TicketPriority.medium,
    TicketStatus status = TicketStatus.newTicket,
    List<TicketRiskFlag> riskFlags = const [],
    DateTime? dueDate,
    String? nextAction,
  }) {
    return MaintenanceTicket(
      id: 'ticket-1',
      landlordId: 'landlord-1',
      propertyId: 'property-1',
      title: 'Test ticket',
      description: 'Test description',
      category: TicketCategory.other,
      priority: priority,
      status: status,
      source: TicketSource.manual,
      reportedAt: DateTime(2026, 1, 10),
      dueDate: dueDate,
      riskFlags: riskFlags,
      attachmentCount: 0,
      createdAt: DateTime(2026, 1, 10),
      updatedAt: DateTime(2026, 1, 10),
      nextAction: nextAction,
    );
  }

  test('urgent priority is urgent', () {
    expect(buildTicket(priority: TicketPriority.urgent).isUrgent, isTrue);
  });

  test('water damage risk is urgent', () {
    expect(
      buildTicket(riskFlags: const [TicketRiskFlag.waterDamage]).isUrgent,
      isTrue,
    );
  });

  test('heating unavailable risk is urgent', () {
    expect(
      buildTicket(riskFlags: const [TicketRiskFlag.heatingUnavailable]).isUrgent,
      isTrue,
    );
  });

  test('resolved ticket is not open and does not need attention', () {
    final ticket = buildTicket(status: TicketStatus.resolved);
    expect(ticket.isClosed, isTrue);
    expect(ticket.needsAttentionAt(DateTime(2026, 1, 12)), isFalse);
  });

  test('closed ticket is not open and does not need attention', () {
    final ticket = buildTicket(status: TicketStatus.closed);
    expect(ticket.isClosed, isTrue);
    expect(ticket.needsAttentionAt(DateTime(2026, 1, 12)), isFalse);
  });

  test('overdue ticket needs attention', () {
    final ticket = buildTicket(dueDate: DateTime(2026, 1, 1));
    expect(ticket.needsAttentionAt(DateTime(2026, 1, 12)), isTrue);
  });
}
