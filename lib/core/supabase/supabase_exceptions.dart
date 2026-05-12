import 'package:casaadmin_torino/core/models/app_exception.dart';

class SupabaseNotConfiguredException extends AppException {
  const SupabaseNotConfiguredException()
      : super(
          'Supabase backend selected but SUPABASE_URL or SUPABASE_ANON_KEY is missing.',
        );
}

class SupabaseFeatureNotImplementedException extends AppException {
  const SupabaseFeatureNotImplementedException(String feature)
      : super('Supabase mode is not implemented yet for $feature.');
}
