import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/translated.dart';
import '../../../data/categories.dart';
import '../../../data/gossip.dart';
import '../../../data/models/tutorial_model.dart';

class TutorialImage extends StatelessWidget {
  const TutorialImage(this.url, {super.key, this.width, this.height});

  final String url;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) => url.startsWith(Tutorial.coverPrefix)
      ? TagCover(url.substring(Tutorial.coverPrefix.length), width: width, height: height)
      : Image.network(
          url,
          width: width,
          height: height,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => SizedBox(width: width, height: height, child: const Icon(Icons.code)),
        );
}

class TagCover extends StatelessWidget {
  const TagCover(this.tag, {super.key, this.width, this.height});

  final String tag;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final names = {...languages, ...frameworks};
    final index = names.values.toList().indexOf(tag);
    final hue = (index * 137.5) % 360;
    final label = names.keys.elementAtOrNull(index) ?? tag;
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            HSLColor.fromAHSL(1, hue, 0.65, 0.28).toColor(),
            HSLColor.fromAHSL(1, (hue + 40) % 360, 0.7, 0.45).toColor(),
          ],
        ),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          children: [
            const Icon(Icons.code, color: Colors.white70, size: 36),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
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
