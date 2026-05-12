import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/features/properties/data/properties_repository.dart';
import 'package:casaadmin_torino/features/properties/domain/property.dart';
import 'package:casaadmin_torino/features/properties/domain/rental_unit.dart';

class MockPropertiesRepository implements PropertiesRepository {
  const MockPropertiesRepository(this.database);

  final MockDatabase database;

  @override
  Future<Property?> getPropertyById(String id) async =>
      database.properties.where((item) => item.id == id).firstOrNull;

  @override
  Future<List<Property>> getProperties() async => database.properties;

  @override
  Future<RentalUnit?> getUnitById(String id) async =>
      database.units.where((item) => item.id == id).firstOrNull;

  @override
  Future<List<RentalUnit>> getUnitsForProperty(String propertyId) async =>
      database.units.where((item) => item.propertyId == propertyId).toList();
}
