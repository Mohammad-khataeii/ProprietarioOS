import 'package:casaadmin_torino/app/widgets/app_section_header.dart';
import 'package:casaadmin_torino/app/widgets/app_loading_state.dart';
import 'package:casaadmin_torino/app/widgets/app_error_state.dart';
import 'package:casaadmin_torino/core/models/app_exception.dart';
import 'package:casaadmin_torino/features/properties/domain/rental_unit.dart';
import 'package:casaadmin_torino/features/auth/presentation/providers/auth_providers.dart';
import 'package:casaadmin_torino/features/properties/presentation/providers/properties_providers.dart';
import 'package:casaadmin_torino/features/tenants/domain/tenant.dart';
import 'package:casaadmin_torino/features/tenants/presentation/providers/tenants_providers.dart';
import 'package:casaadmin_torino/features/tickets/domain/create_ticket_input.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CreateTicketPage extends ConsumerStatefulWidget {
  const CreateTicketPage({super.key});

  @override
  ConsumerState<CreateTicketPage> createState() => _CreateTicketPageState();
}

class _CreateTicketPageState extends ConsumerState<CreateTicketPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _estimatedCostController = TextEditingController();
  String? propertyId;
  String? unitId;
  String? tenantId;
  TicketCategory? category;
  TicketPriority? priority;
  DateTime? dueDate;
  final selectedRiskFlags = <TicketRiskFlag>{};
  bool isSubmitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _estimatedCostController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final landlordAsync = ref.watch(currentLandlordProvider);
    final propertiesAsync = ref.watch(propertiesProvider);
    final AsyncValue<List<RentalUnit>> unitsAsync = propertyId == null
        ? const AsyncData(<RentalUnit>[])
        : ref.watch(unitsForPropertyProvider(propertyId!));
    final AsyncValue<List<Tenant>> tenantOptionsAsync = unitId != null
        ? ref.watch(tenantsForUnitProvider(unitId!))
        : propertyId != null
            ? ref.watch(tenantsForPropertyProvider(propertyId!))
            : const AsyncData(<Tenant>[]);

    if (landlordAsync.isLoading || propertiesAsync.isLoading) {
      return const AppLoadingState(message: 'Loading ticket form...');
    }

    if (landlordAsync.hasError || propertiesAsync.hasError) {
      return const AppErrorState(message: 'Could not load the ticket form.');
    }

    final landlord = landlordAsync.requireValue;
    final properties = propertiesAsync.requireValue;
    final units = unitsAsync.valueOrNull ?? const <RentalUnit>[];
    final tenantOptions = tenantOptionsAsync.valueOrNull ?? const <Tenant>[];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const AppSectionHeader(
          title: 'Create ticket',
          subtitle: 'Record a real issue now so it does not get lost in chat history or memory.',
        ),
        const SizedBox(height: 20),
        Form(
          key: _formKey,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(labelText: 'Title'),
                    validator: (value) => value == null || value.trim().isEmpty ? 'Title is required' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(labelText: 'Description'),
                    maxLines: 4,
                    validator: (value) => value == null || value.trim().isEmpty ? 'Description is required' : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: propertyId,
                    decoration: const InputDecoration(labelText: 'Property'),
                    items: properties
                        .map((property) => DropdownMenuItem(value: property.id, child: Text(property.name)))
                        .toList(),
                    onChanged: (value) => setState(() {
                      propertyId = value;
                      unitId = null;
                      tenantId = null;
                    }),
                    validator: (value) => value == null ? 'Property is required' : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: unitId,
                    decoration: const InputDecoration(labelText: 'Unit'),
                    items: units
                        .map((unit) => DropdownMenuItem(value: unit.id, child: Text(unit.name)))
                        .cast<DropdownMenuItem<String>>()
                        .toList(),
                    onChanged: (value) => setState(() {
                      unitId = value;
                      tenantId = null;
                    }),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: tenantId,
                    decoration: const InputDecoration(labelText: 'Tenant (optional)'),
                    items: tenantOptions
                        .map((tenant) => DropdownMenuItem(value: tenant.id, child: Text(tenant.fullName)))
                        .cast<DropdownMenuItem<String>>()
                        .toList(),
                    onChanged: (value) => setState(() => tenantId = value),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<TicketCategory>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: TicketCategory.values
                        .map((item) => DropdownMenuItem(value: item, child: Text(item.label)))
                        .toList(),
                    onChanged: (value) => setState(() => category = value),
                    validator: (value) => value == null ? 'Category is required' : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<TicketPriority>(
                    initialValue: priority,
                    decoration: const InputDecoration(labelText: 'Priority'),
                    items: TicketPriority.values
                        .map((item) => DropdownMenuItem(value: item, child: Text(item.label)))
                        .toList(),
                    onChanged: (value) => setState(() => priority = value),
                    validator: (value) => value == null ? 'Priority is required' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _estimatedCostController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Estimated cost (optional)'),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          firstDate: DateTime.now().subtract(const Duration(days: 1)),
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                          initialDate: dueDate ?? DateTime.now(),
                        );
                        if (picked != null) {
                          setState(() => dueDate = picked);
                        }
                      },
                      icon: const Icon(Icons.event_outlined),
                      label: Text(dueDate == null ? 'Select due date' : dueDate!.toIso8601String().split('T').first),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Risk flags', style: Theme.of(context).textTheme.titleSmall),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final flag in TicketRiskFlag.values)
                        FilterChip(
                          label: Text(flag.label),
                          selected: selectedRiskFlags.contains(flag),
                          onSelected: (selected) => setState(() {
                            if (selected) {
                              selectedRiskFlags.add(flag);
                            } else {
                              selectedRiskFlags.remove(flag);
                            }
                          }),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton(
                      onPressed: isSubmitting
                          ? null
                          : () async {
                        if (!_formKey.currentState!.validate()) return;
                        setState(() => isSubmitting = true);
                        try {
                          await ref.read(ticketsRepositoryProvider).createTicket(
                                CreateTicketInput(
                                  landlordId: landlord.id,
                                  propertyId: propertyId!,
                                  unitId: unitId,
                                  tenantId: tenantId,
                                  title: _titleController.text.trim(),
                                  description: _descriptionController.text.trim(),
                                  category: category!,
                                  priority: priority!,
                                  dueDate: dueDate,
                                  estimatedCost: double.tryParse(_estimatedCostController.text.trim()),
                                  riskFlags: selectedRiskFlags.toList(),
                                  source: TicketSource.manual,
                                ),
                              );
                          ref.read(ticketsRefreshProvider.notifier).state++;
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Ticket created.')),
                            );
                            context.go('/tickets');
                          }
                        } on AppException catch (error) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(error.message)),
                            );
                          }
                        } finally {
                          if (mounted) {
                            setState(() => isSubmitting = false);
                          }
                        }
                      },
                      child: isSubmitting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Create ticket'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
