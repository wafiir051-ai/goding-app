import 'package:flutter/material.dart';

import '../../../data/models/meal_model.dart';

class MealImage extends StatelessWidget {
  const MealImage(this.url, {super.key, this.width, this.height});

  final String url;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) => Image.network(
    url,
    width: width,
    height: height,
    fit: BoxFit.cover,
    errorBuilder: (_, _, _) => SizedBox(width: width, height: height, child: const Icon(Icons.restaurant)),
  );
}

class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal, required this.onTap});

  final Meal meal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: onTap,
      child: Row(
        children: [
          MealImage(meal.thumbnail, width: 100, height: 100),
          Expanded(
            child: ListTile(
              title: Text(meal.name, maxLines: 2, overflow: TextOverflow.ellipsis),
              subtitle: meal.subtitle.isEmpty ? null : Text(meal.subtitle),
            ),
          ),
        ],
      ),
    ),
  );
}
