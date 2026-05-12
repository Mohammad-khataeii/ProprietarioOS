enum EntityType { property, unit, tenant, ticket, document, cost, message, system }

enum ActionType {
  created,
  updated,
  statusChanged,
  commentAdded,
  attachmentAdded,
  messageGenerated,
  deadlineAdded,
  costAdded,
  documentUploaded,
  resolved,
  closed,
}

class ActivityLogEntry {
  const ActivityLogEntry({
    required this.id,
    required this.landlordId,
    required this.entityType,
    required this.entityId,
    required this.actionType,
    required this.title,
    required this.description,
    required this.createdByName,
    required this.createdAt,
  });

  final String id;
  final String landlordId;
  final EntityType entityType;
  final String entityId;
  final ActionType actionType;
  final String title;
  final String description;
  final String createdByName;
  final DateTime createdAt;
}
