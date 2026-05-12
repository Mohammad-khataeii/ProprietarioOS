import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/features/auth/data/auth_repository.dart';
import 'package:casaadmin_torino/features/auth/domain/landlord_profile.dart';

class MockAuthRepository implements AuthRepository {
  const MockAuthRepository(this.database);

  final MockDatabase database;

  @override
  Future<LandlordProfile> getCurrentLandlord() async => database.landlord;
}
