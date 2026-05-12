import 'package:casaadmin_torino/features/tenants/domain/tenant.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Tenant buildTenant({
    bool hasTaxCode = true,
    bool hasIdDocument = true,
    bool hasResidencePermit = true,
    DateTime? residencePermitExpiryDate,
  }) {
    return Tenant(
      id: 'tenant-1',
      landlordId: 'landlord-1',
      fullName: 'Sara Ahmed',
      preferredLanguage: 'English',
      tenantType: TenantType.student,
      status: TenantStatus.active,
      hasTaxCode: hasTaxCode,
      hasIdDocument: hasIdDocument,
      hasResidencePermit: hasResidencePermit,
      residencePermitExpiryDate: residencePermitExpiryDate,
      notes: '',
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 1),
    );
  }

  test('missing tax code is flagged', () {
    expect(buildTenant(hasTaxCode: false).needsDocumentReviewAt(DateTime(2026, 2, 1)), isTrue);
  });

  test('missing id is flagged', () {
    expect(buildTenant(hasIdDocument: false).needsDocumentReviewAt(DateTime(2026, 2, 1)), isTrue);
  });

  test('residence permit expiring within 60 days is flagged', () {
    expect(
      buildTenant(residencePermitExpiryDate: DateTime(2026, 3, 15))
          .needsDocumentReviewAt(DateTime(2026, 2, 1)),
      isTrue,
    );
  });
}
