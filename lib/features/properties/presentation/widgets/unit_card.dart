import 'package:casaadmin_torino/app/widgets/status_badge.dart';
import 'package:casaadmin_torino/features/properties/domain/rental_unit.dart';
import 'package:flutter/material.dart';

class UnitCard extends StatelessWidget {
  const UnitCard({
    super.key,
    required this.unit,
    required this.tenantNames,
    required this.openTickets,
    this.onTap,
  });

  final RentalUnit unit;
  final List<String> tenantNames;
  final int openTickets;
  final VoidCallback? onTap;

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
                    child: Text(unit.name, style: Theme.of(context).textTheme.titleMedium),
                  ),
                  StatusBadge(label: unit.status.label),
                ],
              ),
              const SizedBox(height: 10),
              Text(unit.unitType.label),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (unit.sizeSqm != null) _Tag('${unit.sizeSqm!.toStringAsFixed(0)} sqm'),
                  _Tag(tenantNames.isEmpty ? 'No current tenant' : tenantNames.join(', ')),
                  _Tag('$openTickets open tickets'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label),
    );
  }
}
