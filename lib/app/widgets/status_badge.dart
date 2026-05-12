import 'package:flutter/material.dart';

enum BadgeSeverity { neutral, success, warning, danger, accent }

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.severity = BadgeSeverity.neutral,
    this.icon,
  });

  final String label;
  final BadgeSeverity severity;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = _colors(severity);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colors.$1,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: colors.$2),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: colors.$2,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }

  (Color, Color) _colors(BadgeSeverity severity) => switch (severity) {
        BadgeSeverity.success => (
            const Color(0xFFEAF7EF),
            const Color(0xFF166534),
          ),
        BadgeSeverity.warning => (
            const Color(0xFFFFF5DB),
            const Color(0xFFB45309),
          ),
        BadgeSeverity.danger => (
            const Color(0xFFFDE8E8),
            const Color(0xFFB91C1C),
          ),
        BadgeSeverity.accent => (
            const Color(0xFFEEF2FF),
            const Color(0xFF4338CA),
          ),
        BadgeSeverity.neutral => (
            const Color(0xFFF1F5F9),
            const Color(0xFF475569),
          ),
      };
}
