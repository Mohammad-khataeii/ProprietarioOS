import 'package:flutter/material.dart';

enum MetricSeverity { neutral, good, warning, danger, accent }

class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.subtitle,
    this.severity = MetricSeverity.neutral,
    this.trend,
    this.onTap,
  });

  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final MetricSeverity severity;
  final String? trend;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = _severityColors(context, severity);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colors.$1,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: colors.$2),
              ),
              const SizedBox(height: 20),
              Text(title, style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 8),
              Text(value, style: Theme.of(context).textTheme.headlineSmall),
              if (subtitle != null) ...[
                const SizedBox(height: 6),
                Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
              ],
              if (trend != null) ...[
                const SizedBox(height: 12),
                Text(
                  trend!,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: colors.$2,
                      ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  (Color, Color) _severityColors(BuildContext context, MetricSeverity severity) {
    final scheme = Theme.of(context).colorScheme;
    return switch (severity) {
      MetricSeverity.good => (
          const Color(0xFFE9F8EF),
          const Color(0xFF15803D),
        ),
      MetricSeverity.warning => (
          const Color(0xFFFFF4D8),
          const Color(0xFFB7791F),
        ),
      MetricSeverity.danger => (
          const Color(0xFFFDE8E8),
          scheme.error,
        ),
      MetricSeverity.accent => (
          const Color(0xFFEEF2FF),
          const Color(0xFF5B5BD6),
        ),
      MetricSeverity.neutral => (
          const Color(0xFFF1F5F9),
          const Color(0xFF334155),
        ),
    };
  }
}
