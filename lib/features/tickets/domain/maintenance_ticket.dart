enum TicketCategory {
  plumbing('Plumbing / Idraulica'),
  electricity('Electricity / Elettricita'),
  heating('Heating / Riscaldamento'),
  boiler('Boiler / Caldaia'),
  appliance('Appliance'),
  humidityMold('Mold and humidity / Muffa e umidita'),
  windowsDoors('Windows and doors / Infissi e porte'),
  keysLocks('Keys and locks / Chiavi e serrature'),
  condominiumIssue('Condominium issue / Problema condominiale'),
  utilityIssue('Utilities / Utenze'),
  internet('Internet'),
  furniture('Furniture'),
  structural('Structural'),
  pest('Pest'),
  noise('Noise'),
  cleaning('Cleaning'),
  contractAdmin('Contract/admin / Contratto e amministrazione'),
  depositDispute('Deposit dispute / Deposito cauzionale'),
  rentPayment('Rent payment / Canone di locazione'),
  other('Other / Altro');

  const TicketCategory(this.label);
  final String label;
}

enum TicketPriority {
  low('Low'),
  medium('Medium'),
  high('High'),
  urgent('Urgent');

  const TicketPriority(this.label);
  final String label;
}

enum TicketStatus {
  newTicket('New'),
  triage('Triage'),
  waitingLandlord('Waiting landlord'),
  waitingTenant('Waiting tenant'),
  contractorAssigned('Contractor assigned'),
  scheduled('Scheduled'),
  inProgress('In progress'),
  resolved('Resolved'),
  closed('Closed'),
  disputed('Disputed');

  const TicketStatus(this.label);
  final String label;
}

enum TicketSource {
  manual('Manual'),
  tenantPortal('Tenant portal'),
  whatsappImport('WhatsApp import'),
  emailImport('Email import'),
  phoneCall('Phone call'),
  inspection('Inspection');

  const TicketSource(this.label);
  final String label;
}

enum TicketRiskFlag {
  healthSafety('Health and safety'),
  legalDeadline('Legal deadline'),
  tenantDispute('Tenant dispute'),
  depositRisk('Deposit risk'),
  waterDamage('Water damage'),
  electricalRisk('Electrical risk'),
  heatingUnavailable('Heating unavailable'),
  moldHealthRisk('Mold health risk'),
  accessNeeded('Access needed'),
  repeatedIssue('Repeated issue'),
  nonEuDocumentExpiry('Residence permit review'),
  formalNoticeNeeded('Formal notice needed'),
  condominiumInvolved('Condominium involved'),
  urgentWinterHeating('Urgent winter heating');

  const TicketRiskFlag(this.label);
  final String label;
}

class MaintenanceTicket {
  const MaintenanceTicket({
    required this.id,
    required this.landlordId,
    required this.propertyId,
    this.unitId,
    this.tenantId,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.source,
    required this.reportedAt,
    this.dueDate,
    this.resolvedAt,
    this.estimatedCost,
    this.actualCost,
    this.contractorName,
    this.contractorPhone,
    this.nextAction,
    required this.riskFlags,
    required this.attachmentCount,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String landlordId;
  final String propertyId;
  final String? unitId;
  final String? tenantId;
  final String title;
  final String description;
  final TicketCategory category;
  final TicketPriority priority;
  final TicketStatus status;
  final TicketSource source;
  final DateTime reportedAt;
  final DateTime? dueDate;
  final DateTime? resolvedAt;
  final double? estimatedCost;
  final double? actualCost;
  final String? contractorName;
  final String? contractorPhone;
  final String? nextAction;
  final List<TicketRiskFlag> riskFlags;
  final int attachmentCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isClosed =>
      status == TicketStatus.resolved || status == TicketStatus.closed;

  bool get isUrgent =>
      priority == TicketPriority.urgent ||
      riskFlags.contains(TicketRiskFlag.healthSafety) ||
      riskFlags.contains(TicketRiskFlag.waterDamage) ||
      riskFlags.contains(TicketRiskFlag.electricalRisk) ||
      riskFlags.contains(TicketRiskFlag.heatingUnavailable) ||
      riskFlags.contains(TicketRiskFlag.urgentWinterHeating) ||
      riskFlags.contains(TicketRiskFlag.moldHealthRisk);

  bool get needsAttention => needsAttentionAt(DateTime.now());

  bool needsAttentionAt(DateTime referenceDate) {
    if (isClosed) return false;
    final overdue = dueDate != null && dueDate!.isBefore(referenceDate);
    return overdue || isUrgent || (nextAction?.isNotEmpty ?? false);
  }

  MaintenanceTicket copyWith({
    TicketStatus? status,
    DateTime? resolvedAt,
    DateTime? updatedAt,
  }) {
    return MaintenanceTicket(
      id: id,
      landlordId: landlordId,
      propertyId: propertyId,
      unitId: unitId,
      tenantId: tenantId,
      title: title,
      description: description,
      category: category,
      priority: priority,
      status: status ?? this.status,
      source: source,
      reportedAt: reportedAt,
      dueDate: dueDate,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      estimatedCost: estimatedCost,
      actualCost: actualCost,
      contractorName: contractorName,
      contractorPhone: contractorPhone,
      nextAction: nextAction,
      riskFlags: riskFlags,
      attachmentCount: attachmentCount,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
