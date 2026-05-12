import 'package:casaadmin_torino/features/properties/domain/property.dart';
import 'package:flutter/material.dart';

class PropertySummaryPanel extends StatelessWidget {
  const PropertySummaryPanel({
    super.key,
    required this.property,
  });

  final Property property;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(property.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              '${property.addressLine1}, ${property.postalCode} ${property.city}',
            ),
            if (property.district != null) ...[
              const SizedBox(height: 4),
              Text('District: ${property.district}'),
            ],
            const SizedBox(height: 16),
            Text(property.notes),
          ],
        ),
      ),
    );
  }
}
