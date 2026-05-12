import 'package:casaadmin_torino/features/activity/domain/activity_log_entry.dart';
import 'package:casaadmin_torino/features/activity/presentation/widgets/activity_list.dart';
import 'package:flutter/material.dart';

class RecentActivityPanel extends StatelessWidget {
  const RecentActivityPanel({
    super.key,
    required this.items,
  });

  final List<ActivityLogEntry> items;

  @override
  Widget build(BuildContext context) => ActivityList(items: items);
}
