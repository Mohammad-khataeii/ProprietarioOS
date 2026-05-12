import 'package:casaadmin_torino/features/documents/domain/document_record.dart';

abstract class DocumentsRepository {
  Future<List<DocumentRecord>> getDocuments();
  Future<List<DocumentRecord>> getDocumentsForProperty(String propertyId);
  Future<List<DocumentRecord>> getDocumentsForUnit(String unitId);
  Future<List<DocumentRecord>> getDocumentsForTenant(String tenantId);
  Future<List<DocumentRecord>> getExpiringDocuments();
}
