import 'package:casaadmin_torino/features/assistant/domain/ai_draft.dart';

abstract class AssistantRepository {
  Future<AiDraft> generateTenantReply({
    required String ticketId,
    required AiTone tone,
    required String language,
  });

  Future<AiDraft> generateContractorMessage({
    required String ticketId,
    required AiTone tone,
    required String language,
  });

  Future<AiDraft> generatePecMessage({
    required String ticketId,
    required AiTone tone,
    required String language,
  });

  Future<AiDraft> generateRegisteredLetterText({
    required String ticketId,
    required AiTone tone,
    required String language,
  });

  Future<AiDraft> generateEvidenceSummary({
    required String ticketId,
    required String language,
  });

  Future<AiDraft> generateFormalNoticeDraft({
    required String ticketId,
    required AiTone tone,
    required String language,
  });

  Future<AiDraft> generateHandoverSummary({
    required String unitId,
    required String language,
  });

  Future<AiDraft> generatePropertySummary({
    required String propertyId,
    required String language,
  });

  Future<AiDraft> generateAccountantSummary({
    required String propertyId,
    required String language,
  });

  Future<List<AiDraft>> getRecentDrafts();
}
