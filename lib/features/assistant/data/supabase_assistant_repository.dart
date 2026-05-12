import 'package:casaadmin_torino/core/supabase/supabase_exceptions.dart';
import 'package:casaadmin_torino/features/assistant/data/assistant_repository.dart';
import 'package:casaadmin_torino/features/assistant/domain/ai_draft.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseAssistantRepository implements AssistantRepository {
  const SupabaseAssistantRepository(this.client);

  final SupabaseClient client;

  @override
  Future<AiDraft> generateAccountantSummary({required String propertyId, required String language}) =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');

  @override
  Future<AiDraft> generateContractorMessage({required String ticketId, required AiTone tone, required String language}) =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');

  @override
  Future<AiDraft> generateEvidenceSummary({required String ticketId, required String language}) =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');

  @override
  Future<AiDraft> generateFormalNoticeDraft({required String ticketId, required AiTone tone, required String language}) =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');

  @override
  Future<AiDraft> generateHandoverSummary({required String unitId, required String language}) =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');

  @override
  Future<AiDraft> generatePecMessage({required String ticketId, required AiTone tone, required String language}) =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');

  @override
  Future<AiDraft> generatePropertySummary({required String propertyId, required String language}) =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');

  @override
  Future<AiDraft> generateRegisteredLetterText({required String ticketId, required AiTone tone, required String language}) =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');

  @override
  Future<List<AiDraft>> getRecentDrafts() =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');

  @override
  Future<AiDraft> generateTenantReply({required String ticketId, required AiTone tone, required String language}) =>
      throw const SupabaseFeatureNotImplementedException('assistant drafts');
}
