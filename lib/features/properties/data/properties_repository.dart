import 'package:casaadmin_torino/features/properties/domain/property.dart';
import 'package:casaadmin_torino/features/properties/domain/rental_unit.dart';

abstract class PropertiesRepository {
  Future<List<Property>> getProperties();
  Future<Property?> getPropertyById(String id);
  Future<List<RentalUnit>> getUnitsForProperty(String propertyId);
  Future<RentalUnit?> getUnitById(String id);
}
