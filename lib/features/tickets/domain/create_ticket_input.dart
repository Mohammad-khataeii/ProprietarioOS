import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';

class CreateTicketInput {
  const CreateTicketInput({
    required this.landlordId,
    required this.propertyId,
    this.unitId,
    this.tenantId,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    this.dueDate,
    this.estimatedCost,
    required this.riskFlags,
    required this.source,
  });

  final String landlordId;
  final String propertyId;
  final String? unitId;
  final String? tenantId;
  final String title;
  final String description;
  final TicketCategory category;
  final TicketPriority priority;
  final DateTime? dueDate;
  final double? estimatedCost;
  final List<TicketRiskFlag> riskFlags;
  final TicketSource source;
}
