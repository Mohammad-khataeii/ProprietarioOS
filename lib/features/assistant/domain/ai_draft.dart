enum AiDraftType {
  tenantReply,
  contractorMessage,
  pecMessage,
  registeredLetterText,
  formalNotice,
  repairSummary,
  evidenceSummary,
  rentReminder,
  depositReturnNote,
  depositDisputeNote,
  moveInReportSummary,
  moveOutReportSummary,
  accountantSummary,
  missingDocumentsSummary,
  propertySituationSummary,
}

enum AiTone { friendly, neutral, firm, formal }

class AiDraft {
  const AiDraft({
    required this.id,
    required this.landlordId,
    this.ticketId,
    this.tenantId,
    this.propertyId,
    this.unitId,
    required this.draftType,
    required this.tone,
    required this.language,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  final String id;
  final String landlordId;
  final String? ticketId;
  final String? tenantId;
  final String? propertyId;
  final String? unitId;
  final AiDraftType draftType;
  final AiTone tone;
  final String language;
  final String title;
  final String body;
  final DateTime createdAt;
}
