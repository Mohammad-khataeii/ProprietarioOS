import 'package:casaadmin_torino/app/responsive/adaptive_scaffold.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/features/assistant/presentation/pages/assistant_page.dart';
import 'package:casaadmin_torino/features/costs/presentation/pages/costs_page.dart';
import 'package:casaadmin_torino/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:casaadmin_torino/features/documents/presentation/pages/documents_page.dart';
import 'package:casaadmin_torino/features/properties/presentation/pages/properties_page.dart';
import 'package:casaadmin_torino/features/properties/presentation/pages/property_detail_page.dart';
import 'package:casaadmin_torino/features/properties/presentation/pages/unit_detail_page.dart';
import 'package:casaadmin_torino/features/settings/presentation/pages/settings_page.dart';
import 'package:casaadmin_torino/features/tenants/presentation/pages/tenant_detail_page.dart';
import 'package:casaadmin_torino/features/tenants/presentation/pages/tenants_page.dart';
import 'package:casaadmin_torino/features/tickets/presentation/pages/create_ticket_page.dart';
import 'package:casaadmin_torino/features/tickets/presentation/pages/ticket_detail_page.dart';
import 'package:casaadmin_torino/features/tickets/presentation/pages/tickets_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  const destinations = [
    NavDestinationItem(
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
      route: '/dashboard',
    ),
    NavDestinationItem(
      label: 'Properties',
      icon: Icons.apartment_outlined,
      selectedIcon: Icons.apartment,
      route: '/properties',
    ),
    NavDestinationItem(
      label: 'Tickets',
      icon: Icons.build_circle_outlined,
      selectedIcon: Icons.build_circle,
      route: '/tickets',
    ),
    NavDestinationItem(
      label: 'Tenants',
      icon: Icons.people_outline,
      selectedIcon: Icons.people,
      route: '/tenants',
    ),
    NavDestinationItem(
      label: 'Documents',
      icon: Icons.folder_outlined,
      selectedIcon: Icons.folder,
      route: '/documents',
    ),
    NavDestinationItem(
      label: 'Costs',
      icon: Icons.receipt_long_outlined,
      selectedIcon: Icons.receipt_long,
      route: '/costs',
    ),
    NavDestinationItem(
      label: 'Assistant',
      icon: Icons.auto_awesome_outlined,
      selectedIcon: Icons.auto_awesome,
      route: '/assistant',
    ),
    NavDestinationItem(
      label: 'Settings',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
      route: '/settings',
    ),
  ];

  return GoRouter(
    initialLocation: '/dashboard',
    errorBuilder: (context, state) => Scaffold(
      body: AppErrorState(
        message: state.error == null ? 'Page not found.' : state.error.toString(),
      ),
    ),
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          final location = state.uri.toString();
          final selectedIndex = destinations.indexWhere(
            (item) => location.startsWith(item.route),
          );
          return AdaptiveScaffold(
            destinations: destinations,
            selectedIndex: selectedIndex < 0 ? 0 : selectedIndex,
            onDestinationSelected: (index) => context.go(destinations[index].route),
            child: child,
          );
        },
        routes: [
          GoRoute(path: '/', redirect: (context, state) => '/dashboard'),
          GoRoute(path: '/dashboard', builder: (context, state) => const DashboardPage()),
          GoRoute(
            path: '/properties',
            builder: (context, state) => const PropertiesPage(),
            routes: [
              GoRoute(
                path: ':propertyId',
                builder: (context, state) => PropertyDetailPage(
                  propertyId: state.pathParameters['propertyId']!,
                ),
                routes: [
                  GoRoute(
                    path: 'units/:unitId',
                    builder: (context, state) => UnitDetailPage(
                      propertyId: state.pathParameters['propertyId']!,
                      unitId: state.pathParameters['unitId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/tenants',
            builder: (context, state) => const TenantsPage(),
            routes: [
              GoRoute(
                path: ':tenantId',
                builder: (context, state) =>
                    TenantDetailPage(tenantId: state.pathParameters['tenantId']!),
              ),
            ],
          ),
          GoRoute(
            path: '/tickets',
            builder: (context, state) => const TicketsPage(),
            routes: [
              GoRoute(path: 'new', builder: (context, state) => const CreateTicketPage()),
              GoRoute(
                path: ':ticketId',
                builder: (context, state) =>
                    TicketDetailPage(ticketId: state.pathParameters['ticketId']!),
              ),
            ],
          ),
          GoRoute(path: '/documents', builder: (context, state) => const DocumentsPage()),
          GoRoute(path: '/costs', builder: (context, state) => const CostsPage()),
          GoRoute(path: '/assistant', builder: (context, state) => const AssistantPage()),
          GoRoute(path: '/settings', builder: (context, state) => const SettingsPage()),
        ],
      ),
    ],
  );
});
