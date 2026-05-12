enum UnitType {
  apartment('Apartment'),
  room('Room'),
  studio('Studio'),
  shop('Shop'),
  garage('Garage'),
  storage('Storage'),
  other('Other');

  const UnitType(this.label);
  final String label;
}

enum UnitStatus {
  vacant('Vacant'),
  occupied('Occupied'),
  maintenance('Maintenance'),
  unavailable('Unavailable');

  const UnitStatus(this.label);
  final String label;
}

class RentalUnit {
  const RentalUnit({
    required this.id,
    required this.propertyId,
    required this.name,
    this.floor,
    this.internalCode,
    required this.unitType,
    this.sizeSqm,
    this.bedroomCount,
    this.bathroomCount,
    required this.status,
    required this.currentTenantIds,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String propertyId;
  final String name;
  final String? floor;
  final String? internalCode;
  final UnitType unitType;
  final double? sizeSqm;
  final int? bedroomCount;
  final int? bathroomCount;
  final UnitStatus status;
  final List<String> currentTenantIds;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
}
