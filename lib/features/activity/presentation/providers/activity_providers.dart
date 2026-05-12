import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final recentActivityProvider = FutureProvider(
  (ref) => ref.watch(activityRepositoryProvider).getRecentActivity(),
);
