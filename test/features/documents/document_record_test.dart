import 'package:casaadmin_torino/features/documents/domain/document_record.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  DocumentRecord buildRecord({
    required DocumentStatus status,
    DateTime? expiryDate,
  }) {
    return DocumentRecord(
      id: 'doc-1',
      landlordId: 'landlord-1',
      title: 'Residence permit',
      documentType: DocumentType.residencePermit,
      status: status,
      expiryDate: expiryDate,
      notes: '',
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 1),
    );
  }

  test('expired date becomes expired', () {
    final record = buildRecord(
      status: DocumentStatus.valid,
      expiryDate: DateTime(2026, 1, 1),
    );
    expect(record.computedStatusAt(DateTime(2026, 2, 1)), DocumentStatus.expired);
  });

  test('within 30 days becomes expiring soon', () {
    final record = buildRecord(
      status: DocumentStatus.valid,
      expiryDate: DateTime(2026, 2, 20),
    );
    expect(record.computedStatusAt(DateTime(2026, 2, 1)), DocumentStatus.expiringSoon);
  });

  test('future date becomes valid', () {
    final record = buildRecord(
      status: DocumentStatus.expiringSoon,
      expiryDate: DateTime(2026, 5, 1),
    );
    expect(record.computedStatusAt(DateTime(2026, 2, 1)), DocumentStatus.valid);
  });

  test('null date keeps stored status', () {
    final record = buildRecord(status: DocumentStatus.draft);
    expect(record.computedStatusAt(DateTime(2026, 2, 1)), DocumentStatus.draft);
  });
}
