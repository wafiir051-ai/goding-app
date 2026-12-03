import 'package:flutter/material.dart';

import '../../../core/services/translation_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/translated.dart';
import '../../../data/gossip.dart';

class GossipCard extends StatelessWidget {
  const GossipCard(this.gossip, {super.key});

  final Gossip gossip;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(gradient: AppTheme.gradient, borderRadius: BorderRadius.circular(18)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        _part('Eh, sini deh...'.t, gossip.story),
        _part('Dramanya'.t, gossip.drama),
        _part('Bocoran orang dalam'.t, gossip.tip),
      ],
    ),
  );

  Widget _part(String title, String body) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 4,
    children: [
      Text(
        title,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
      ),
      Translated(
        body,
        from: 'id',
        builder: (value) => Text(value, style: const TextStyle(color: Colors.white)),
      ),
    ],
  );
}

class GossipBubble extends StatelessWidget {
  const GossipBubble(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.symmetric(vertical: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(gradient: AppTheme.gradient, borderRadius: BorderRadius.circular(14)),
    child: Row(
      spacing: 10,
      children: [
        const Icon(Icons.record_voice_over, color: Colors.white),
        Expanded(
          child: Translated(
            text,
            from: 'id',
            builder: (value) => Text(value, style: const TextStyle(color: Colors.white)),
          ),
        ),
      ],
    ),
  );
}
