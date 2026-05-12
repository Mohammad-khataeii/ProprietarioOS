import 'package:flutter/material.dart';

class AssistantDisclaimer extends StatelessWidget {
  const AssistantDisclaimer({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFEEF2FF),
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          'Administrative draft only. This is not legal advice. Review before sending, especially for PEC, raccomandata A/R, contract changes, deposits, and disputes.',
        ),
      ),
    );
  }
}
