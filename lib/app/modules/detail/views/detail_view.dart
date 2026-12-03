import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/views/meal_card.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: Obx(() {
        final meal = controller.meal.value;
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 300,
              pinned: true,
              stretch: true,
              flexibleSpace: FlexibleSpaceBar(background: MealImage(meal.thumbnail)),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
              sliver: SliverList.list(
                children: [
                  Text(meal.name, style: text.headlineSmall),
                  Text(meal.subtitle),
                  const SizedBox(height: 20),
                  if (controller.isLoading.value) const Center(child: CircularProgressIndicator()),
                  if (controller.errorMessage.isNotEmpty) ...[
                    Text(controller.errorMessage.value),
                    TextButton(onPressed: controller.fetch, child: const Text('Coba Lagi')),
                  ],
                  if (meal.ingredients.isNotEmpty) ...[
                    Text('Bahan', style: text.titleLarge),
                    for (final item in meal.ingredients) Text('•  $item'),
                    const SizedBox(height: 20),
                  ],
                  if (meal.instructions.isNotEmpty) ...[
                    Text('Cara memasak', style: text.titleLarge),
                    Text(meal.instructions),
                  ],
                ],
              ),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.save,
        icon: const Icon(Icons.bookmark_add_outlined),
        label: const Text('Simpan + Catatan'),
      ),
    );
  }
}
