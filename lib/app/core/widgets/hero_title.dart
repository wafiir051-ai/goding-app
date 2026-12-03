import 'package:flutter/material.dart';

import '../services/translation_service.dart';
import '../theme/app_theme.dart';

class HeroTitle extends StatelessWidget {
  const HeroTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.headlineMedium!
        .copyWith(fontWeight: FontWeight.w800, height: 1.2);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 12, 4, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Belajar Ngoding'.t, style: style),
          Text('dengan Gosip'.t, style: style.copyWith(color: AppTheme.cyan)),
        ],
      ),
    );
  }
}
