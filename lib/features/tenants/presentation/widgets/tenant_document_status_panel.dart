import 'package:casaadmin_torino/core/utils/date_formatters.dart';
import 'package:casaadmin_torino/features/tenants/domain/tenant.dart';
import 'package:flutter/material.dart';

class TenantDocumentStatusPanel extends StatelessWidget {
  const TenantDocumentStatusPanel({
    super.key,
    required this.tenant,
  });

  final Tenant tenant;

  @override
  Widget build(BuildContext context) {
    final rows = <String>[
      if (!tenant.hasTaxCode) 'Tax code / Codice fiscale missing',
      if (!tenant.hasIdDocument) 'ID document needs upload',
      if (!tenant.hasResidencePermit) 'Residence permit file missing',
      if (tenant.residencePermitExpiryDate != null)
        'Residence permit date: ${DateFormatters.longDate(tenant.residencePermitExpiryDate)}',
      if (tenant.leaseEndDate != null)
        'Lease end date: ${DateFormatters.longDate(tenant.leaseEndDate)}',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Document review', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            if (rows.isEmpty) const Text('Tenant documents look complete in mock mode.'),
            for (final row in rows) Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(row),
            ),
          ],
        ),
      ),
    );
  }
}
