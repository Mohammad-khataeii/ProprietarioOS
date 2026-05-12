import 'package:casaadmin_torino/app/widgets/app_empty_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_record.dart';
import 'package:casaadmin_torino/features/costs/presentation/providers/costs_providers.dart';
import 'package:casaadmin_torino/features/costs/presentation/widgets/cost_card.dart';
import 'package:casaadmin_torino/features/costs/presentation/widgets/cost_summary_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CostsPage extends ConsumerStatefulWidget {
  const CostsPage({super.key});

  @override
  ConsumerState<CostsPage> createState() => _CostsPageState();
}

class _CostsPageState extends ConsumerState<CostsPage> {
  PaymentStatus? status;
  CostCategory? category;

  @override
  Widget build(BuildContext context) {
    final costsAsync = ref.watch(costsProvider);
    final summaryAsync = ref.watch(costSummaryProvider);
    if (costsAsync.isLoading || summaryAsync.isLoading) {
      return const AppLoadingState();
    }
    if (costsAsync.hasError || summaryAsync.hasError) {
      return const AppErrorState(message: 'Could not load costs.');
    }

    final costs = costsAsync.value!
        .where((item) => status == null || item.paymentStatus == status)
        .where((item) => category == null || item.category == category)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        AppSectionHeader(
          title: 'Costs',
          subtitle: 'Track repairs, condominium expenses, utilities, and deposit deductions.',
          action: FilledButton.tonal(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Add cost flow can be added next.')),
            ),
            child: const Text('Add cost'),
          ),
        ),
        const SizedBox(height: 16),
        CostSummaryBar(summary: summaryAsync.value!),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          children: [
            DropdownButton<PaymentStatus?>(
              value: status,
              hint: const Text('Payment status'),
              items: [
                const DropdownMenuItem<PaymentStatus?>(value: null, child: Text('All statuses')),
                ...PaymentStatus.values.map((item) => DropdownMenuItem(value: item, child: Text(item.label))),
              ],
              onChanged: (value) => setState(() => status = value),
            ),
            DropdownButton<CostCategory?>(
              value: category,
              hint: const Text('Category'),
              items: [
                const DropdownMenuItem<CostCategory?>(value: null, child: Text('All categories')),
                ...CostCategory.values.map((item) => DropdownMenuItem(value: item, child: Text(item.label))),
              ],
              onChanged: (value) => setState(() => category = value),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (costs.isEmpty)
          const AppEmptyState(
            title: 'No costs recorded',
            message: 'Track repairs, condominium expenses, utilities, and deposit deductions.',
          )
        else
          ...costs.map((cost) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: CostCard(cost: cost),
              )),
      ],
    );
  }
}
