import 'package:casaadmin_torino/app/widgets/metric_card.dart';
import 'package:casaadmin_torino/core/utils/money_formatters.dart';
import 'package:casaadmin_torino/features/dashboard/domain/dashboard_summary.dart';
import 'package:flutter/material.dart';

class DashboardMetricGrid extends StatelessWidget {
  const DashboardMetricGrid({
    super.key,
    required this.summary,
  });

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final cards = [
      MetricCard(title: 'Properties', value: '${summary.totalProperties}', icon: Icons.apartment_outlined),
      MetricCard(title: 'Units', value: '${summary.totalUnits}', icon: Icons.meeting_room_outlined),
      MetricCard(title: 'Active tenants', value: '${summary.activeTenants}', icon: Icons.people_outline),
      MetricCard(title: 'Open tickets', value: '${summary.openTickets}', icon: Icons.build_outlined, severity: MetricSeverity.warning, subtitle: '${summary.urgentTickets} urgent'),
      MetricCard(title: 'Heating urgent', value: '${summary.heatingUrgentTickets}', icon: Icons.thermostat_outlined, severity: MetricSeverity.danger),
      MetricCard(title: 'Docs expiring soon', value: '${summary.documentsExpiringSoon}', icon: Icons.folder_open_outlined, severity: MetricSeverity.warning),
      MetricCard(title: 'Lease endings', value: '${summary.upcomingLeaseEndings}', icon: Icons.event_outlined, severity: MetricSeverity.warning),
      MetricCard(title: 'Repair costs this month', value: MoneyFormatters.eur(summary.thisMonthRepairCosts), icon: Icons.euro_outlined, severity: MetricSeverity.accent),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth > 1100 ? 4 : constraints.maxWidth > 700 ? 2 : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cards.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.45,
          ),
          itemBuilder: (_, index) => cards[index],
        );
      },
    );
  }
}
