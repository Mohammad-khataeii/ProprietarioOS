enum PropertyType {
  apartmentBuilding('Apartment building / Palazzina'),
  singleApartment('Single apartment / Appartamento'),
  sharedStudentApartment('Shared student apartment / Appartamento studenti'),
  studentHouse('Student house / Casa studenti'),
  house('House / Casa'),
  commercialUnit('Commercial unit / Locale commerciale'),
  garage('Garage / Box auto'),
  mixed('Mixed / Uso misto'),
  other('Other / Altro');

  const PropertyType(this.label);
  final String label;
}

class Property {
  const Property({
    required this.id,
    required this.landlordId,
    required this.name,
    required this.addressLine1,
    this.addressLine2,
    this.district,
    required this.city,
    required this.postalCode,
    required this.country,
    required this.propertyType,
    required this.notes,
    required this.unitCount,
    required this.activeTenantCount,
    required this.openTicketCount,
    required this.urgentTicketCount,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String landlordId;
  final String name;
  final String addressLine1;
  final String? addressLine2;
  final String? district;
  final String city;
  final String postalCode;
  final String country;
  final PropertyType propertyType;
  final String notes;
  final int unitCount;
  final int activeTenantCount;
  final int openTicketCount;
  final int urgentTicketCount;
  final DateTime createdAt;
  final DateTime updatedAt;
}
