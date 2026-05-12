import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/features/assistant/data/assistant_repository.dart';
import 'package:casaadmin_torino/features/assistant/domain/ai_draft.dart';
import 'package:uuid/uuid.dart';

class MockAssistantRepository implements AssistantRepository {
  MockAssistantRepository(this.database) : _uuid = const Uuid();

  final MockDatabase database;
  final Uuid _uuid;

  @override
  Future<AiDraft> generateAccountantSummary({
    required String propertyId,
    required String language,
  }) async => _addDraft(
        propertyId: propertyId,
        title: 'Accountant summary ready',
        draftType: AiDraftType.accountantSummary,
        tone: AiTone.neutral,
        language: language,
        body:
            'This property summary groups current repair costs, condominium items, and draft deductions. Review receipts before sharing with the commercialista.',
      );

  @override
  Future<AiDraft> generateContractorMessage({
    required String ticketId,
    required AiTone tone,
    required String language,
  }) async => _addDraft(
        ticketId: ticketId,
        title: 'Contractor update request',
        draftType: AiDraftType.contractorMessage,
        tone: tone,
        language: language,
        body:
            'Hello, I need your next available slot for this issue in Torino. Please confirm access requirements, expected timing, and whether you need photos before visiting.',
      );

  @override
  Future<AiDraft> generateEvidenceSummary({
    required String ticketId,
    required String language,
  }) async => _addDraft(
        ticketId: ticketId,
        title: 'Repair evidence summary',
        draftType: AiDraftType.evidenceSummary,
        tone: AiTone.neutral,
        language: language,
        body:
            'Current file includes tenant report, timeline notes, and cost references. Add final photos and invoices before using this summary in a dispute or deposit review.',
      );

  @override
  Future<AiDraft> generateFormalNoticeDraft({
    required String ticketId,
    required AiTone tone,
    required String language,
  }) async => _addDraft(
        ticketId: ticketId,
        title: 'Formal notice draft',
        draftType: AiDraftType.formalNotice,
        tone: tone,
        language: language,
        body:
            'Administrative draft only. Review the timeline, payment status, and attached evidence before sending any formal notice.',
      );

  @override
  Future<AiDraft> generateHandoverSummary({
    required String unitId,
    required String language,
  }) async => _addDraft(
        unitId: unitId,
        title: 'Handover summary draft',
        draftType: AiDraftType.moveOutReportSummary,
        tone: AiTone.neutral,
        language: language,
        body:
            'Move-in or move-out notes should list room condition, meter readings, missing keys, and any cleaning or damage follow-up still pending.',
      );

  @override
  Future<AiDraft> generatePecMessage({
    required String ticketId,
    required AiTone tone,
    required String language,
  }) async => _addDraft(
        ticketId: ticketId,
        title: 'PEC draft waiting for review',
        draftType: AiDraftType.pecMessage,
        tone: tone,
        language: language,
        body:
            'Oggetto: Comunicazione amministrativa relativa all’immobile\n\nBuongiorno,\nsi riepiloga la situazione attuale e si conferma la presa in carico della segnalazione. Verificare la bozza prima di eventuale invio tramite PEC.\n\nAdministrative draft only.',
      );

  @override
  Future<AiDraft> generatePropertySummary({
    required String propertyId,
    required String language,
  }) async => _addDraft(
        propertyId: propertyId,
        title: 'Property situation summary',
        draftType: AiDraftType.propertySituationSummary,
        tone: AiTone.neutral,
        language: language,
        body:
            'This property currently has open maintenance items, document follow-up, and recent cost activity. Use this summary before speaking with owners, contractors, or your accountant.',
      );

  @override
  Future<AiDraft> generateRegisteredLetterText({
    required String ticketId,
    required AiTone tone,
    required String language,
  }) async => _addDraft(
        ticketId: ticketId,
        title: 'Raccomandata A/R text draft',
        draftType: AiDraftType.registeredLetterText,
        tone: tone,
        language: language,
        body:
            'Administrative draft for raccomandata A/R. Confirm names, dates, amounts, and attachments before sending.',
      );

  @override
  Future<List<AiDraft>> getRecentDrafts() async => database.drafts;

  @override
  Future<AiDraft> generateTenantReply({
    required String ticketId,
    required AiTone tone,
    required String language,
  }) async => _addDraft(
        ticketId: ticketId,
        title: 'Tenant reply draft',
        draftType: AiDraftType.tenantReply,
        tone: tone,
        language: language,
        body:
            'Hi, thanks for the update. I have recorded the issue and I am reviewing the next step now. Please keep access available and send any extra photos that may help.',
      );

  Future<AiDraft> _addDraft({
    String? ticketId,
    String? propertyId,
    String? unitId,
    required String title,
    required AiDraftType draftType,
    required AiTone tone,
    required String language,
    required String body,
  }) async {
    final draft = AiDraft(
      id: _uuid.v4(),
      landlordId: database.landlord.id,
      ticketId: ticketId,
      propertyId: propertyId,
      unitId: unitId,
      draftType: draftType,
      tone: tone,
      language: language,
      title: title,
      body: body,
      createdAt: DateTime.now(),
    );
    database.drafts.insert(0, draft);
    return draft;
  }
}
