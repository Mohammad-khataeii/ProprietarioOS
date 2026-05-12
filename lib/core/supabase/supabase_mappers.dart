import 'package:casaadmin_torino/features/activity/domain/activity_log_entry.dart';
import 'package:casaadmin_torino/features/assistant/domain/ai_draft.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_record.dart';
import 'package:casaadmin_torino/features/documents/domain/document_record.dart';
import 'package:casaadmin_torino/features/properties/domain/property.dart';
import 'package:casaadmin_torino/features/properties/domain/rental_unit.dart';
import 'package:casaadmin_torino/features/tenants/domain/tenant.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';

T _enumFromDb<T>(String? value, Map<String, T> values, T fallback) =>
    values[value] ?? fallback;

extension PropertyTypeDb on PropertyType {
  String toDb() => switch (this) {
        PropertyType.apartmentBuilding => 'apartment_building',
        PropertyType.singleApartment => 'single_apartment',
        PropertyType.sharedStudentApartment => 'shared_student_apartment',
        PropertyType.studentHouse => 'student_house',
        PropertyType.house => 'house',
        PropertyType.commercialUnit => 'commercial_unit',
        PropertyType.garage => 'garage',
        PropertyType.mixed => 'mixed',
        PropertyType.other => 'other',
      };

  static PropertyType fromDb(String? value) => _enumFromDb(
        value,
        {
          'apartment_building': PropertyType.apartmentBuilding,
          'single_apartment': PropertyType.singleApartment,
          'shared_student_apartment': PropertyType.sharedStudentApartment,
          'student_house': PropertyType.studentHouse,
          'house': PropertyType.house,
          'commercial_unit': PropertyType.commercialUnit,
          'garage': PropertyType.garage,
          'mixed': PropertyType.mixed,
          'other': PropertyType.other,
        },
        PropertyType.other,
      );
}

extension UnitTypeDb on UnitType {
  String toDb() => name;
  static UnitType fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in UnitType.values) item.name: item},
        UnitType.other,
      );
}

extension UnitStatusDb on UnitStatus {
  String toDb() => name;
  static UnitStatus fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in UnitStatus.values) item.name: item},
        UnitStatus.unavailable,
      );
}

extension TenantTypeDb on TenantType {
  String toDb() => name;
  static TenantType fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in TenantType.values) item.name: item},
        TenantType.other,
      );
}

extension TenantStatusDb on TenantStatus {
  String toDb() => name;
  static TenantStatus fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in TenantStatus.values) item.name: item},
        TenantStatus.active,
      );
}

extension TicketCategoryDb on TicketCategory {
  String toDb() => name;
  static TicketCategory fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in TicketCategory.values) item.name: item},
        TicketCategory.other,
      );
}

extension TicketPriorityDb on TicketPriority {
  String toDb() => name;
  static TicketPriority fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in TicketPriority.values) item.name: item},
        TicketPriority.medium,
      );
}

extension TicketStatusDb on TicketStatus {
  String toDb() => name;
  static TicketStatus fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in TicketStatus.values) item.name: item},
        TicketStatus.newTicket,
      );
}

extension TicketSourceDb on TicketSource {
  String toDb() => name;
  static TicketSource fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in TicketSource.values) item.name: item},
        TicketSource.manual,
      );
}

extension TicketRiskFlagDb on TicketRiskFlag {
  String toDb() => name;
  static TicketRiskFlag fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in TicketRiskFlag.values) item.name: item},
        TicketRiskFlag.repeatedIssue,
      );
}

extension DocumentTypeDb on DocumentType {
  String toDb() => name;
  static DocumentType fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in DocumentType.values) item.name: item},
        DocumentType.other,
      );
}

extension DocumentStatusDb on DocumentStatus {
  String toDb() => name;
  static DocumentStatus fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in DocumentStatus.values) item.name: item},
        DocumentStatus.valid,
      );
}

extension CostCategoryDb on CostCategory {
  String toDb() => name;
  static CostCategory fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in CostCategory.values) item.name: item},
        CostCategory.other,
      );
}

extension PaidByDb on PaidBy {
  String toDb() => name;
  static PaidBy fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in PaidBy.values) item.name: item},
        PaidBy.unknown,
      );
}

extension PaymentStatusDb on PaymentStatus {
  String toDb() => name;
  static PaymentStatus fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in PaymentStatus.values) item.name: item},
        PaymentStatus.unpaid,
      );
}

extension EntityTypeDb on EntityType {
  String toDb() => name;
  static EntityType fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in EntityType.values) item.name: item},
        EntityType.system,
      );
}

extension ActionTypeDb on ActionType {
  String toDb() => name;
  static ActionType fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in ActionType.values) item.name: item},
        ActionType.updated,
      );
}

extension AiDraftTypeDb on AiDraftType {
  String toDb() => name;
  static AiDraftType fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in AiDraftType.values) item.name: item},
        AiDraftType.propertySituationSummary,
      );
}

extension AiToneDb on AiTone {
  String toDb() => name;
  static AiTone fromDb(String? value) => _enumFromDb(
        value,
        {for (final item in AiTone.values) item.name: item},
        AiTone.neutral,
      );
}
