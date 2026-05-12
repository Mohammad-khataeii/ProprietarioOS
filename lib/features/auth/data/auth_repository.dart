import 'package:casaadmin_torino/features/auth/domain/landlord_profile.dart';

abstract class AuthRepository {
  Future<LandlordProfile> getCurrentLandlord();
}
