import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/services/theme_service.dart';
import '../../../core/widgets/reveal.dart';
import '../../../routes/app_routes.dart';
import '../../../data/gossip.dart';
import '../controllers/home_controller.dart';
import 'category_bar.dart';
import 'gossip_card.dart';
import 'tutorial_card.dart';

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
            decoration: const InputDecoration(hintText: 'Cari tutorial...', prefixIcon: Icon(Icons.search)),
          ),
        ),
        CategoryBar(selected: controller.category),
        Expanded(child: Obx(_content)),
      ],
    ),
  );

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
    if (controller.tutorials.isEmpty) {
      return const Center(child: Text('Tutorial tidak ditemukan. Coba kata lain.'));
    }
    final story = gossip[controller.category.value];
    return RefreshIndicator(
      onRefresh: controller.load,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          if (story != null) Reveal(key: ValueKey(story), child: GossipCard(story)),
          for (final tutorial in controller.tutorials)
            Reveal(
              key: ValueKey(tutorial.id),
              child: TutorialCard(
                tutorial: tutorial,
                onTap: () => Get.toNamed(Routes.detail, arguments: tutorial),
              ),
            ),
        ],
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
