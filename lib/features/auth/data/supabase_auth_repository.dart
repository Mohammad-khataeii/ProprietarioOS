import 'package:casaadmin_torino/core/supabase/supabase_tables.dart';
import 'package:casaadmin_torino/features/auth/data/auth_repository.dart';
import 'package:casaadmin_torino/features/auth/domain/landlord_profile.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseAuthRepository implements AuthRepository {
  const SupabaseAuthRepository(this.client);

  final SupabaseClient client;

  @override
  Future<LandlordProfile> getCurrentLandlord() async {
    final user = client.auth.currentUser;
    if (user == null) {
      throw const AuthException('No authenticated landlord session found.');
    }

    final row = await client
        .from(SupabaseTables.landlordProfiles)
        .select()
        .eq('id', user.id)
        .single();

    return LandlordProfile(
      id: row['id'] as String,
      fullName: row['full_name'] as String,
      email: row['email'] as String,
      phone: (row['phone'] as String?) ?? '',
      businessName: row['business_name'] as String?,
      preferredLanguage: (row['preferred_language'] as String?) ?? 'en',
      city: (row['city'] as String?) ?? 'Torino',
      country: (row['country'] as String?) ?? 'Italy',
      createdAt: DateTime.parse(row['created_at'] as String),
    );
  }
}
