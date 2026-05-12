import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/core/constants/app_constants.dart';
import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final landlordAsync = ref.watch(currentLandlordProvider);
    final config = ref.watch(appConfigProvider);
    return landlordAsync.when(
      loading: () => const AppLoadingState(),
      error: (error, _) => AppErrorState(message: error.toString()),
      data: (landlord) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const AppSectionHeader(
            title: 'Settings',
            subtitle: 'Profile, backend mode, and rollout readiness for the next phase.',
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(landlord.fullName, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(landlord.email),
                  Text(landlord.phone),
                  const SizedBox(height: 8),
                  Text('City: ${AppConstants.city}'),
                  Text('Country: ${AppConstants.country}'),
                  Text('App mode: Mock data'),
                  Text('Backend mode: ${config.backendMode.name}'),
                  Text('Flavor: ${config.flavor}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...const [
            _SettingTile('Language', 'English first, Italian localization ready later'),
            _SettingTile('Notifications', 'Reminders and tenant deadlines can be added next'),
            _SettingTile('Subscription', 'Billing is not connected in this build'),
            _SettingTile('Data export', 'Commercialista export can be added from repositories'),
            _SettingTile('Supabase readiness', 'Repository interfaces and config are already prepared'),
          ],
        ],
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile(this.title, this.subtitle);

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}
