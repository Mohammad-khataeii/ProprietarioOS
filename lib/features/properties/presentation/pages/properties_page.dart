import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/app/widgets/search_filter_bar.dart';
import 'package:casaadmin_torino/features/properties/presentation/providers/properties_providers.dart';
import 'package:casaadmin_torino/features/properties/presentation/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PropertiesPage extends ConsumerStatefulWidget {
  const PropertiesPage({super.key});

  @override
  ConsumerState<PropertiesPage> createState() => _PropertiesPageState();
}

class _PropertiesPageState extends ConsumerState<PropertiesPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final propertiesAsync = ref.watch(propertiesProvider);
    return propertiesAsync.when(
      loading: () => const AppLoadingState(),
      error: (error, _) => AppErrorState(message: error.toString()),
      data: (properties) {
        final filtered = properties.where((property) {
          final source = '${property.name} ${property.district ?? ''} ${property.propertyType.label}'.toLowerCase();
          return source.contains(query.toLowerCase());
        }).toList();
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AppSectionHeader(
              title: 'Properties',
              subtitle: 'Keep every apartment, room, and issue under one Torino operating view.',
              action: FilledButton.tonal(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Add property flow can be connected next.')),
                ),
                child: const Text('Add property'),
              ),
            ),
            const SizedBox(height: 16),
            SearchFilterBar(
              hintText: 'Search by name, district, or type',
              onChanged: (value) => setState(() => query = value),
            ),
            const SizedBox(height: 16),
            if (filtered.isEmpty)
              const AppEmptyState(
                title: 'No properties found',
                message: 'Start with one apartment or student house and build a clean property history from day one.',
              )
            else
              ...filtered.map(
                (property) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: PropertyCard(
                    property: property,
                    onTap: () => context.go('/properties/${property.id}'),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
