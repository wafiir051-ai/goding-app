import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/services/theme_service.dart';
import '../../../core/widgets/reveal.dart';
import '../../../routes/app_routes.dart';
import '../controllers/home_controller.dart';
import 'meal_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Goding'),
      actions: [
        IconButton(
          tooltip: 'Ganti tema',
          onPressed: ThemeService.to.toggle,
          icon: const Icon(Icons.brightness_6_outlined),
        ),
        IconButton(
          tooltip: 'Catatan tersimpan',
          onPressed: () => Get.toNamed(Routes.saved),
          icon: const Icon(Icons.bookmarks_outlined),
        ),
      ],
    ),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            controller: controller.searchController,
            onChanged: (value) => controller.query.value = value,
            onSubmitted: (_) => controller.load(),
            textInputAction: TextInputAction.search,
            decoration: const InputDecoration(hintText: 'Cari resep...', prefixIcon: Icon(Icons.search)),
          ),
        ),
        SizedBox(height: 48, child: Obx(_chips)),
        Expanded(child: Obx(_content)),
      ],
    ),
  );

  Widget _chips() {
    final selected = controller.category.value;
    final names = ['', ...controller.categories];
    return ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      children: [
        for (final name in names)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text(name.isEmpty ? 'Semua' : name),
              selected: selected == name,
              onSelected: (_) => controller.category.value = name,
            ),
          ),
      ],
    );
  }

  Widget _content() {
    if (controller.isLoading.value) return const _Loading();
    if (controller.errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            const Icon(Icons.wifi_off, size: 48),
            Text(controller.errorMessage.value, textAlign: TextAlign.center),
            OutlinedButton(onPressed: controller.load, child: const Text('Coba Lagi')),
          ],
        ),
      );
    }
    if (controller.meals.isEmpty) return const Center(child: Text('Resep tidak ditemukan. Coba kata lain.'));
    return RefreshIndicator(
      onRefresh: controller.load,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: controller.meals.length,
        itemBuilder: (_, index) => Reveal(
          child: MealCard(
            meal: controller.meals[index],
            onTap: () => Get.toNamed(Routes.detail, arguments: controller.meals[index]),
          ),
        ),
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Shimmer.fromColors(
      baseColor: colors.surfaceContainerHighest,
      highlightColor: colors.surfaceContainerLow,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 6,
        itemBuilder: (_, _) => const Card(child: SizedBox(height: 100)),
      ),
    );
  }
}
