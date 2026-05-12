import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/core/models/app_exception.dart';
import 'package:casaadmin_torino/features/tickets/data/mock_tickets_repository.dart';
import 'package:casaadmin_torino/features/tickets/domain/create_ticket_input.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late MockDatabase database;
  late MockTicketsRepository repository;

  setUp(() {
    database = MockDatabase.seed();
    repository = MockTicketsRepository(database);
  });

  test('createTicket inserts ticket', () async {
    final before = database.tickets.length;
    final ticket = await repository.createTicket(
      const CreateTicketInput(
        landlordId: 'landlord-1',
        propertyId: 'p1',
        title: 'New heating check',
        description: 'Heating review needed',
        category: TicketCategory.heating,
        priority: TicketPriority.high,
        riskFlags: [TicketRiskFlag.heatingUnavailable],
        source: TicketSource.manual,
      ),
    );

    expect(database.tickets.length, before + 1);
    expect(database.tickets.first.id, ticket.id);
  });

  test('updateTicketStatus updates existing ticket', () async {
    final ticket = database.tickets.first;
    final updated = await repository.updateTicketStatus(ticket.id, TicketStatus.resolved);

    expect(updated.status, TicketStatus.resolved);
    expect(database.tickets.first.status, TicketStatus.resolved);
  });

  test('updateTicketStatus for missing ticket throws AppException', () async {
    expect(
      () => repository.updateTicketStatus('missing-ticket', TicketStatus.closed),
      throwsA(isA<AppException>()),
    );
  });
}
