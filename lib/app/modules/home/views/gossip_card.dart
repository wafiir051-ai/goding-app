import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/translated.dart';
import '../../../core/services/translation_service.dart';

class GossipCard extends StatelessWidget {
  const GossipCard(this.story, {super.key});

  final String story;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(gradient: AppTheme.gradient, borderRadius: BorderRadius.circular(18)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(
          'Versi Gosip'.t,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        Translated(
          story,
          from: 'id',
          builder: (value) => Text(value, style: const TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
}
