enum TenantType {
  student('Student'),
  erasmus('Erasmus'),
  worker('Worker'),
  family('Family'),
  company('Company'),
  other('Other');

  const TenantType(this.label);
  final String label;
}

enum TenantStatus {
  active('Active'),
  pending('Pending'),
  past('Past'),
  blocked('Blocked');

  const TenantStatus(this.label);
  final String label;
}

class Tenant {
  const Tenant({
    required this.id,
    required this.landlordId,
    required this.fullName,
    this.email,
    this.phone,
    required this.preferredLanguage,
    this.nationality,
    required this.tenantType,
    this.unitId,
    this.leaseStartDate,
    this.leaseEndDate,
    required this.status,
    this.emergencyContactName,
    this.emergencyContactPhone,
    required this.hasTaxCode,
    required this.hasIdDocument,
    required this.hasResidencePermit,
    this.residencePermitExpiryDate,
    this.depositAmount,
    this.monthlyRentAmount,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String landlordId;
  final String fullName;
  final String? email;
  final String? phone;
  final String preferredLanguage;
  final String? nationality;
  final TenantType tenantType;
  final String? unitId;
  final DateTime? leaseStartDate;
  final DateTime? leaseEndDate;
  final TenantStatus status;
  final String? emergencyContactName;
  final String? emergencyContactPhone;
  final bool hasTaxCode;
  final bool hasIdDocument;
  final bool hasResidencePermit;
  final DateTime? residencePermitExpiryDate;
  final double? depositAmount;
  final double? monthlyRentAmount;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get needsDocumentReview => needsDocumentReviewAt(DateTime.now());

  bool needsDocumentReviewAt(DateTime referenceDate) =>
      !hasTaxCode ||
      !hasIdDocument ||
      !hasResidencePermit ||
      (residencePermitExpiryDate != null &&
          residencePermitExpiryDate!.isBefore(
            referenceDate.add(const Duration(days: 60)),
          )) ||
      (leaseEndDate != null &&
          leaseEndDate!.isBefore(referenceDate.add(const Duration(days: 60))));
}
