import 'package:casaadmin_torino/app/app_config.dart';
import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/core/supabase/supabase_client_provider.dart';
import 'package:casaadmin_torino/core/supabase/supabase_exceptions.dart';
import 'package:casaadmin_torino/features/activity/data/activity_repository.dart';
import 'package:casaadmin_torino/features/activity/data/mock_activity_repository.dart';
import 'package:casaadmin_torino/features/activity/data/supabase_activity_repository.dart';
import 'package:casaadmin_torino/features/assistant/data/assistant_repository.dart';
import 'package:casaadmin_torino/features/assistant/data/mock_assistant_repository.dart';
import 'package:casaadmin_torino/features/assistant/data/supabase_assistant_repository.dart';
import 'package:casaadmin_torino/features/auth/data/auth_repository.dart';
import 'package:casaadmin_torino/features/auth/data/mock_auth_repository.dart';
import 'package:casaadmin_torino/features/auth/data/supabase_auth_repository.dart';
import 'package:casaadmin_torino/features/costs/data/costs_repository.dart';
import 'package:casaadmin_torino/features/costs/data/mock_costs_repository.dart';
import 'package:casaadmin_torino/features/costs/data/supabase_costs_repository.dart';
import 'package:casaadmin_torino/features/dashboard/data/dashboard_repository.dart';
import 'package:casaadmin_torino/features/dashboard/data/mock_dashboard_repository.dart';
import 'package:casaadmin_torino/features/dashboard/data/supabase_dashboard_repository.dart';
import 'package:casaadmin_torino/features/documents/data/documents_repository.dart';
import 'package:casaadmin_torino/features/documents/data/mock_documents_repository.dart';
import 'package:casaadmin_torino/features/documents/data/supabase_documents_repository.dart';
import 'package:casaadmin_torino/features/properties/data/mock_properties_repository.dart';
import 'package:casaadmin_torino/features/properties/data/properties_repository.dart';
import 'package:casaadmin_torino/features/properties/data/supabase_properties_repository.dart';
import 'package:casaadmin_torino/features/tenants/data/mock_tenants_repository.dart';
import 'package:casaadmin_torino/features/tenants/data/tenants_repository.dart';
import 'package:casaadmin_torino/features/tenants/data/supabase_tenants_repository.dart';
import 'package:casaadmin_torino/features/tickets/data/mock_tickets_repository.dart';
import 'package:casaadmin_torino/features/tickets/data/tickets_repository.dart';
import 'package:casaadmin_torino/features/tickets/data/supabase_tickets_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appConfigProvider = Provider<AppConfig>((ref) => AppConfig.fromEnvironment());

final mockDatabaseProvider = Provider<MockDatabase>((ref) => MockDatabase.seed());

final ticketsRefreshProvider = StateProvider<int>((ref) => 0);
final assistantRefreshProvider = StateProvider<int>((ref) => 0);

void _ensureSupabaseConfigured(AppConfig config) {
  if (!config.hasSupabaseConfig) {
    throw const SupabaseNotConfiguredException();
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  return switch (config.backendMode) {
    BackendMode.mock => MockAuthRepository(ref.watch(mockDatabaseProvider)),
    BackendMode.supabase => () {
        _ensureSupabaseConfigured(config);
        return SupabaseAuthRepository(ref.watch(supabaseClientProvider));
      }(),
  };
});

final propertiesRepositoryProvider = Provider<PropertiesRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  return switch (config.backendMode) {
    BackendMode.mock => MockPropertiesRepository(ref.watch(mockDatabaseProvider)),
    BackendMode.supabase => () {
        _ensureSupabaseConfigured(config);
        return SupabasePropertiesRepository(ref.watch(supabaseClientProvider));
      }(),
  };
});

final tenantsRepositoryProvider = Provider<TenantsRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  return switch (config.backendMode) {
    BackendMode.mock => MockTenantsRepository(ref.watch(mockDatabaseProvider)),
    BackendMode.supabase => () {
        _ensureSupabaseConfigured(config);
        return SupabaseTenantsRepository(ref.watch(supabaseClientProvider));
      }(),
  };
});

final ticketsRepositoryProvider = Provider<TicketsRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  return switch (config.backendMode) {
    BackendMode.mock => MockTicketsRepository(ref.watch(mockDatabaseProvider)),
    BackendMode.supabase => () {
        _ensureSupabaseConfigured(config);
        return SupabaseTicketsRepository(ref.watch(supabaseClientProvider));
      }(),
  };
});

final documentsRepositoryProvider = Provider<DocumentsRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  return switch (config.backendMode) {
    BackendMode.mock => MockDocumentsRepository(ref.watch(mockDatabaseProvider)),
    BackendMode.supabase => () {
        _ensureSupabaseConfigured(config);
        return SupabaseDocumentsRepository(ref.watch(supabaseClientProvider));
      }(),
  };
});

final costsRepositoryProvider = Provider<CostsRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  return switch (config.backendMode) {
    BackendMode.mock => MockCostsRepository(ref.watch(mockDatabaseProvider)),
    BackendMode.supabase => () {
        _ensureSupabaseConfigured(config);
        return SupabaseCostsRepository(ref.watch(supabaseClientProvider));
      }(),
  };
});

final activityRepositoryProvider = Provider<ActivityRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  return switch (config.backendMode) {
    BackendMode.mock => MockActivityRepository(ref.watch(mockDatabaseProvider)),
    BackendMode.supabase => () {
        _ensureSupabaseConfigured(config);
        return SupabaseActivityRepository(ref.watch(supabaseClientProvider));
      }(),
  };
});

final assistantRepositoryProvider = Provider<AssistantRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  return switch (config.backendMode) {
    BackendMode.mock => MockAssistantRepository(ref.watch(mockDatabaseProvider)),
    BackendMode.supabase => () {
        _ensureSupabaseConfigured(config);
        return SupabaseAssistantRepository(ref.watch(supabaseClientProvider));
      }(),
  };
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  return switch (config.backendMode) {
    BackendMode.mock => MockDashboardRepository(ref.watch(mockDatabaseProvider)),
    BackendMode.supabase => () {
        _ensureSupabaseConfigured(config);
        return SupabaseDashboardRepository(ref.watch(supabaseClientProvider));
      }(),
  };
});

final currentLandlordProvider = FutureProvider(
  (ref) => ref.watch(authRepositoryProvider).getCurrentLandlord(),
);
