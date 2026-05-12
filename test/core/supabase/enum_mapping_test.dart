import 'package:casaadmin_torino/core/supabase/supabase_mappers.dart';
import 'package:casaadmin_torino/features/costs/domain/cost_record.dart';
import 'package:casaadmin_torino/features/documents/domain/document_record.dart';
import 'package:casaadmin_torino/features/properties/domain/property.dart';
import 'package:casaadmin_torino/features/tickets/domain/maintenance_ticket.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('property type db mapping round-trips', () {
    expect(PropertyTypeDb.fromDb('shared_student_apartment'), PropertyType.sharedStudentApartment);
    expect(PropertyType.sharedStudentApartment.toDb(), 'shared_student_apartment');
  });

  test('ticket status db mapping round-trips', () {
    expect(TicketStatusDb.fromDb('contractorAssigned'), TicketStatus.contractorAssigned);
    expect(TicketStatus.contractorAssigned.toDb(), 'contractorAssigned');
  });

  test('document status unknown value falls back safely', () {
    expect(DocumentStatusDb.fromDb('unexpected_status'), DocumentStatus.valid);
  });

  test('cost category unknown value falls back safely', () {
    expect(CostCategoryDb.fromDb('unexpected_category'), CostCategory.other);
  });
}
