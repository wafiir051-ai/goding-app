import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:get/get.dart';

import '../../home/views/tutorial_card.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: Obx(() {
        final tutorial = controller.tutorial.value;
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 300,
              pinned: true,
              stretch: true,
              flexibleSpace: FlexibleSpaceBar(background: TutorialImage(tutorial.thumbnail)),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
              sliver: SliverList.list(
                children: [
                  Text(tutorial.name, style: text.headlineSmall),
                  Text(tutorial.subtitle),
                  const SizedBox(height: 20),
                  if (controller.isLoading.value) const Center(child: CircularProgressIndicator()),
                  if (controller.errorMessage.isNotEmpty) ...[
                    Text(controller.errorMessage.value),
                    TextButton(onPressed: controller.fetch, child: const Text('Coba Lagi')),
                  ],
                  if (tutorial.body.isNotEmpty)
                    MarkdownBody(data: tutorial.body, selectable: true)
                  else
                    Text(tutorial.description),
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
