import 'package:flutter/material.dart';

import '../../../data/models/tutorial_model.dart';

class TutorialImage extends StatelessWidget {
  const TutorialImage(this.url, {super.key, this.width, this.height});

  final String url;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) => Image.network(
    url,
    width: width,
    height: height,
    fit: BoxFit.cover,
    errorBuilder: (_, _, _) => SizedBox(width: width, height: height, child: const Icon(Icons.code)),
  );
}

class TutorialCard extends StatelessWidget {
  const TutorialCard({super.key, required this.tutorial, required this.onTap});

  final Tutorial tutorial;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: onTap,
      child: Row(
        children: [
          TutorialImage(tutorial.thumbnail, width: 100, height: 100),
          Expanded(
            child: ListTile(
              title: Text(tutorial.name, maxLines: 2, overflow: TextOverflow.ellipsis),
              subtitle: tutorial.subtitle.isEmpty ? null : Text(tutorial.subtitle),
            ),
          ),
        ],
      ),
    ),
  );
}
