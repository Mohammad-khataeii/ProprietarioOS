class CostSummary {
  const CostSummary({
    required this.totalThisMonth,
    required this.totalUnpaid,
    required this.totalDisputed,
    required this.totalPaid,
    required this.repairTotal,
    required this.maintenanceTotal,
    required this.condominiumTotal,
  });

  final double totalThisMonth;
  final double totalUnpaid;
  final double totalDisputed;
  final double totalPaid;
  final double repairTotal;
  final double maintenanceTotal;
  final double condominiumTotal;
}
