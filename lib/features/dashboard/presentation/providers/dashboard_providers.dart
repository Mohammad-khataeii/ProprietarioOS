import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dashboardSummaryProvider = FutureProvider((ref) async {
  ref.watch(ticketsRefreshProvider);
  ref.watch(assistantRefreshProvider);
  return ref.watch(dashboardRepositoryProvider).getSummary();
});
