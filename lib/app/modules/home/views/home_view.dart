import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/services/theme_service.dart';
import '../../../core/widgets/reveal.dart';
import '../../../routes/app_routes.dart';
import '../../../data/gossip.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/hero_title.dart';
import '../../../core/widgets/language_button.dart';
import '../controllers/home_controller.dart';
import 'category_bar.dart';
import 'gossip_card.dart';
import 'tutorial_card.dart';
import '../../../core/services/translation_service.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          const _TopBar(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: controller.searchController,
              onChanged: (value) => controller.query.value = value,
              onSubmitted: (_) => controller.load(),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Cari tutorial...'.t,
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          ),
          CategoryBar(selected: controller.category),
          Expanded(child: Obx(_content)),
        ],
      ),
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
            OutlinedButton(onPressed: controller.load, child: Text('Coba Lagi'.t)),
          ],
        ),
      );
    }
    if (controller.tutorials.isEmpty) {
      return Center(child: Text('Tutorial tidak ditemukan. Coba kata lain.'.t));
    }
    final story = gossip[controller.category.value] ?? generalGossip;
    return RefreshIndicator(
      onRefresh: controller.load,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          if (story == generalGossip && controller.query.value.isEmpty) const HeroTitle(),
          Reveal(key: ValueKey(story), child: GossipCard(story)),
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

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
    padding: const EdgeInsets.fromLTRB(8, 4, 4, 4),
    decoration: BoxDecoration(
      color: Theme.of(context).cardTheme.color,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: AppTheme.cyan.withValues(alpha: 0.18)),
    ),
    child: Row(
      children: [
        ClipOval(child: Image.asset('assets/images/logo.png', width: 36, height: 36)),
        const SizedBox(width: 10),
        const Expanded(
          child: Text('Goding', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        ),
        const LanguageButton(),
        IconButton(
          tooltip: 'Ganti tema'.t,
          onPressed: ThemeService.to.toggle,
          icon: const Icon(Icons.brightness_6_outlined),
        ),
        IconButton(
          tooltip: 'Catatan tersimpan'.t,
          onPressed: () => Get.toNamed(Routes.saved),
          icon: const Icon(Icons.bookmarks_outlined),
        ),
      ],
    ),
  );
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
