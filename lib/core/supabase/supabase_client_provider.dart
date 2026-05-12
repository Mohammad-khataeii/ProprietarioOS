import 'package:casaadmin_torino/app/app_config.dart';
import 'package:casaadmin_torino/core/supabase/supabase_exceptions.dart';
import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.backendMode != BackendMode.supabase || !config.hasSupabaseConfig) {
    throw const SupabaseNotConfiguredException();
  }
  return Supabase.instance.client;
});
