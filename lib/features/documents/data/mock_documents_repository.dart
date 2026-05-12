import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/features/documents/data/documents_repository.dart';
import 'package:casaadmin_torino/features/documents/domain/document_record.dart';

class MockDocumentsRepository implements DocumentsRepository {
  const MockDocumentsRepository(this.database);

  final MockDatabase database;

  @override
  Future<List<DocumentRecord>> getDocuments() async => database.documents;

  @override
  Future<List<DocumentRecord>> getDocumentsForProperty(String propertyId) async =>
      database.documents.where((item) => item.propertyId == propertyId).toList();

  @override
  Future<List<DocumentRecord>> getDocumentsForTenant(String tenantId) async =>
      database.documents.where((item) => item.tenantId == tenantId).toList();

  @override
  Future<List<DocumentRecord>> getDocumentsForUnit(String unitId) async =>
      database.documents.where((item) => item.unitId == unitId).toList();

  @override
  Future<List<DocumentRecord>> getExpiringDocuments() async => database.documents
      .where((item) => item.computedStatus == DocumentStatus.expiringSoon)
      .toList();
}
