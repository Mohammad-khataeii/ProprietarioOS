import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final costsProvider = FutureProvider(
  (ref) => ref.watch(costsRepositoryProvider).getCosts(),
);

final costSummaryProvider = FutureProvider(
  (ref) => ref.watch(costsRepositoryProvider).getCostSummary(),
);
