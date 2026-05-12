import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final propertiesProvider = FutureProvider(
  (ref) => ref.watch(propertiesRepositoryProvider).getProperties(),
);

final propertyByIdProvider = FutureProvider.family(
  (ref, String propertyId) =>
      ref.watch(propertiesRepositoryProvider).getPropertyById(propertyId),
);

final unitsForPropertyProvider = FutureProvider.family(
  (ref, String propertyId) =>
      ref.watch(propertiesRepositoryProvider).getUnitsForProperty(propertyId),
);

final unitByIdProvider = FutureProvider.family(
  (ref, String unitId) => ref.watch(propertiesRepositoryProvider).getUnitById(unitId),
);
