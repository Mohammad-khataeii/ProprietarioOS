import 'package:casaadmin_torino/app/widgets/status_badge.dart';
import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/features/tenants/domain/tenant.dart';
import 'package:flutter/material.dart';

class TenantCard extends StatelessWidget {
  const TenantCard({
    super.key,
    required this.tenant,
    required this.locationLabel,
    required this.onTap,
  });

  final Tenant tenant;
  final String locationLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(tenant.fullName, style: Theme.of(context).textTheme.titleMedium)),
                  StatusBadge(label: tenant.status.label),
                ],
              ),
              const SizedBox(height: 8),
              Text('${tenant.tenantType.label} • $locationLabel'),
              const SizedBox(height: 8),
              if (tenant.phone != null) Text(tenant.phone!),
              if (tenant.leaseEndDate != null)
                Text('Lease ends ${DateFormatters.longDate(tenant.leaseEndDate)}'),
              if (tenant.needsDocumentReview) ...[
                const SizedBox(height: 12),
                const StatusBadge(
                  label: 'Check tenant documents',
                  severity: BadgeSeverity.warning,
                  icon: Icons.warning_amber_rounded,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
