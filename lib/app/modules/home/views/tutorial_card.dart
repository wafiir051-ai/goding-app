import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/translated.dart';
import '../../../data/gossip.dart';
import '../../../data/models/tutorial_model.dart';

class TutorialImage extends StatelessWidget {
  const TutorialImage(this.url, {super.key, this.width, this.height});

  final String url;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) => url.isEmpty
      ? Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(gradient: AppTheme.gradient),
          alignment: Alignment.center,
          padding: const EdgeInsets.all(6),
          child: ClipOval(child: Image.asset('assets/images/logo.png')),
        )
      : Image.network(
          url,
          width: width,
          height: height,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => SizedBox(width: width, height: height, child: const Icon(Icons.code)),
        );
}

class TutorialCard extends StatelessWidget {
  const TutorialCard({super.key, required this.tutorial, required this.onTap});

  final Tutorial tutorial;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(aspectRatio: 1000 / 420, child: TutorialImage(tutorial.thumbnail)),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Translated(
                    tutorial.name,
                    from: tutorial.sourceLanguage,
                    builder: (value) =>
                        Text(value, style: text.titleMedium!.copyWith(fontWeight: FontWeight.w700)),
                  ),
                  Translated(
                    teaserFor(tutorial.name),
                    from: 'id',
                    builder: (value) =>
                        Text(value, style: text.bodyMedium!.copyWith(fontStyle: FontStyle.italic)),
                  ),
                  if (tutorial.subtitle.isNotEmpty)
                    Text(tutorial.subtitle, style: text.bodySmall!.copyWith(color: AppTheme.cyan)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
