import 'package:casaadmin_torino/app/widgets/status_badge.dart';
import 'package:casaadmin_torino/features/properties/domain/property.dart';
import 'package:flutter/material.dart';

class PropertyCard extends StatelessWidget {
  const PropertyCard({
    super.key,
    required this.property,
    required this.onTap,
  });

  final Property property;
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
                  Expanded(
                    child: Text(property.name, style: Theme.of(context).textTheme.titleMedium),
                  ),
                  StatusBadge(
                    label: property.propertyType.label,
                    severity: BadgeSeverity.accent,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text('${property.addressLine1}, ${property.district ?? property.city}'),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _MetaChip(label: '${property.unitCount} units'),
                  _MetaChip(label: '${property.activeTenantCount} active tenants'),
                  _MetaChip(label: '${property.openTicketCount} open tickets'),
                  _MetaChip(label: '${property.urgentTicketCount} urgent'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label),
    );
  }
}
