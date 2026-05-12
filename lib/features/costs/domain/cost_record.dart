enum CostCategory {
  repair('Repair'),
  maintenance('Maintenance'),
  utility('Utility'),
  condominium('Condominium'),
  tax('Tax'),
  insurance('Insurance'),
  cleaning('Cleaning'),
  contractor('Contractor'),
  legal('Legal'),
  admin('Admin'),
  furniture('Furniture'),
  registeredLetter('Registered letter'),
  other('Other');

  const CostCategory(this.label);
  final String label;
}

enum PaidBy { landlord, tenant, shared, unknown }

enum PaymentStatus {
  unpaid('Unpaid'),
  scheduled('Scheduled'),
  paid('Paid'),
  reimbursed('Reimbursed'),
  disputed('Disputed');

  const PaymentStatus(this.label);
  final String label;
}

class CostRecord {
  const CostRecord({
    required this.id,
    required this.landlordId,
    this.propertyId,
    this.unitId,
    this.ticketId,
    required this.title,
    required this.amount,
    required this.currency,
    required this.category,
    required this.paidBy,
    required this.paymentStatus,
    required this.date,
    this.vendorName,
    this.invoiceDocumentId,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String landlordId;
  final String? propertyId;
  final String? unitId;
  final String? ticketId;
  final String title;
  final double amount;
  final String currency;
  final CostCategory category;
  final PaidBy paidBy;
  final PaymentStatus paymentStatus;
  final DateTime date;
  final String? vendorName;
  final String? invoiceDocumentId;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
}
