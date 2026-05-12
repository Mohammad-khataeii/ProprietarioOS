import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final ticketsProvider = FutureProvider((ref) async {
  ref.watch(ticketsRefreshProvider);
  return ref.watch(ticketsRepositoryProvider).getTickets();
});

final ticketByIdProvider = FutureProvider.family((ref, String ticketId) async {
  ref.watch(ticketsRefreshProvider);
  return ref.watch(ticketsRepositoryProvider).getTicketById(ticketId);
});

final filteredTicketsProvider = FutureProvider.family(
  (ref, TicketFilterState filters) async {
    final tickets = await ref.watch(ticketsProvider.future);
    return tickets.where((ticket) {
      final matchesQuery = filters.query.isEmpty ||
          ticket.title.toLowerCase().contains(filters.query.toLowerCase()) ||
          ticket.description.toLowerCase().contains(filters.query.toLowerCase());
      final matchesStatus = filters.status == null || ticket.status == filters.status;
      final matchesPriority =
          filters.priority == null || ticket.priority == filters.priority;
      final matchesCategory =
          filters.category == null || ticket.category == filters.category;
      return matchesQuery && matchesStatus && matchesPriority && matchesCategory;
    }).toList();
  },
);

class TicketFilterState {
  const TicketFilterState({
    this.query = '',
    this.status,
    this.priority,
    this.category,
  });

  final String query;
  final TicketStatus? status;
  final TicketPriority? priority;
  final TicketCategory? category;
}
