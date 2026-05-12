import 'package:casaadmin_torino/app/app_config.dart';
import 'package:casaadmin_torino/core/mock/mock_database.dart';
import 'package:casaadmin_torino/features/activity/data/activity_repository.dart';
import 'package:casaadmin_torino/features/activity/data/mock_activity_repository.dart';
import 'package:casaadmin_torino/features/assistant/data/assistant_repository.dart';
import 'package:casaadmin_torino/features/assistant/data/mock_assistant_repository.dart';
import 'package:casaadmin_torino/features/auth/data/auth_repository.dart';
import 'package:casaadmin_torino/features/auth/data/mock_auth_repository.dart';
import 'package:casaadmin_torino/features/costs/data/costs_repository.dart';
import 'package:casaadmin_torino/features/costs/data/mock_costs_repository.dart';
import 'package:casaadmin_torino/features/dashboard/data/dashboard_repository.dart';
import 'package:casaadmin_torino/features/dashboard/data/mock_dashboard_repository.dart';
import 'package:casaadmin_torino/features/documents/data/documents_repository.dart';
import 'package:casaadmin_torino/features/documents/data/mock_documents_repository.dart';
import 'package:casaadmin_torino/features/properties/data/mock_properties_repository.dart';
import 'package:casaadmin_torino/features/properties/data/properties_repository.dart';
import 'package:casaadmin_torino/features/tenants/data/mock_tenants_repository.dart';
import 'package:casaadmin_torino/features/tenants/data/tenants_repository.dart';
import 'package:casaadmin_torino/features/tickets/data/mock_tickets_repository.dart';
import 'package:casaadmin_torino/features/tickets/data/tickets_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appConfigProvider = Provider<AppConfig>((ref) => AppConfig.fromEnvironment());

final mockDatabaseProvider = Provider<MockDatabase>((ref) => MockDatabase.seed());

final ticketsRefreshProvider = StateProvider<int>((ref) => 0);
final assistantRefreshProvider = StateProvider<int>((ref) => 0);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => MockAuthRepository(ref.watch(mockDatabaseProvider)),
);
final propertiesRepositoryProvider = Provider<PropertiesRepository>(
  (ref) => MockPropertiesRepository(ref.watch(mockDatabaseProvider)),
);
final tenantsRepositoryProvider = Provider<TenantsRepository>(
  (ref) => MockTenantsRepository(ref.watch(mockDatabaseProvider)),
);
final ticketsRepositoryProvider = Provider<TicketsRepository>(
  (ref) => MockTicketsRepository(ref.watch(mockDatabaseProvider)),
);
final documentsRepositoryProvider = Provider<DocumentsRepository>(
  (ref) => MockDocumentsRepository(ref.watch(mockDatabaseProvider)),
);
final costsRepositoryProvider = Provider<CostsRepository>(
  (ref) => MockCostsRepository(ref.watch(mockDatabaseProvider)),
);
final activityRepositoryProvider = Provider<ActivityRepository>(
  (ref) => MockActivityRepository(ref.watch(mockDatabaseProvider)),
);
final assistantRepositoryProvider = Provider<AssistantRepository>(
  (ref) => MockAssistantRepository(ref.watch(mockDatabaseProvider)),
);
final dashboardRepositoryProvider = Provider<DashboardRepository>(
  (ref) => MockDashboardRepository(ref.watch(mockDatabaseProvider)),
);

final currentLandlordProvider = FutureProvider(
  (ref) => ref.watch(authRepositoryProvider).getCurrentLandlord(),
);
