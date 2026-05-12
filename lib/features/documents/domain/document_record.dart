enum DocumentType {
  leaseContract('Lease contract / Contratto di locazione'),
  contractRegistrationReceipt('Contract registration receipt / Ricevuta registrazione contratto'),
  rliForm('RLI form / Modello RLI'),
  tenantIdDocument('Tenant ID document / Documento identita inquilino'),
  tenantTaxCode('Tenant tax code / Codice fiscale inquilino'),
  residencePermit('Residence permit / Permesso di soggiorno'),
  moveInReport('Move-in report / Verbale di consegna'),
  moveOutReport('Move-out report / Verbale di riconsegna'),
  depositReceipt('Deposit receipt / Ricevuta deposito cauzionale'),
  rentPaymentReceipt('Rent payment receipt / Ricevuta pagamento canone'),
  condominiumExpenses('Condominium expenses / Spese condominiali'),
  utilityBill('Utility bill / Bolletta'),
  energyCertificateApe('APE energy certificate / APE'),
  boilerMaintenance('Boiler maintenance / Manutenzione caldaia'),
  insurancePolicy('Insurance policy / Polizza assicurativa'),
  formalNotice('Formal notice / Diffida'),
  registeredLetterReceipt('Registered letter receipt / Ricevuta raccomandata A/R'),
  pecReceipt('PEC receipt / Ricevuta PEC'),
  maintenanceInvoice('Maintenance invoice / Fattura manutenzione'),
  taxDocument('Tax document / Documento fiscale'),
  other('Other / Altro');

  const DocumentType(this.label);
  final String label;
}

enum DocumentStatus {
  valid('Valid'),
  expiringSoon('Expiring soon'),
  expired('Expired'),
  missing('Missing'),
  draft('Draft');

  const DocumentStatus(this.label);
  final String label;
}

class DocumentRecord {
  const DocumentRecord({
    required this.id,
    required this.landlordId,
    this.propertyId,
    this.unitId,
    this.tenantId,
    required this.title,
    required this.documentType,
    required this.status,
    this.expiryDate,
    this.fileUrl,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String landlordId;
  final String? propertyId;
  final String? unitId;
  final String? tenantId;
  final String title;
  final DocumentType documentType;
  final DocumentStatus status;
  final DateTime? expiryDate;
  final String? fileUrl;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  DocumentStatus get computedStatus => computedStatusAt(DateTime.now());

  DocumentStatus computedStatusAt(DateTime referenceDate) {
    if (expiryDate == null) return status;
    if (expiryDate!.isBefore(referenceDate)) return DocumentStatus.expired;
    if (expiryDate!.isBefore(referenceDate.add(const Duration(days: 30)))) {
      return DocumentStatus.expiringSoon;
    }
    return DocumentStatus.valid;
  }
}
