import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:get/get.dart';

import '../../../core/widgets/translated.dart';
import '../../home/views/tutorial_card.dart';
import '../controllers/detail_controller.dart';
import '../../../core/services/translation_service.dart';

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
                  Translated(tutorial.name, builder: (value) => Text(value, style: text.headlineSmall)),
                  Text(tutorial.subtitle),
                  const SizedBox(height: 20),
                  if (controller.isLoading.value) const Center(child: CircularProgressIndicator()),
                  if (controller.errorMessage.isNotEmpty) ...[
                    Text(controller.errorMessage.value),
                    TextButton(onPressed: controller.fetch, child: Text('Coba Lagi'.t)),
                  ],
                  if (tutorial.body.isNotEmpty)
                    Translated(
                      tutorial.body,
                      markdown: true,
                      builder: (value) => MarkdownBody(data: value, selectable: true),
                    )
                  else
                    Translated(tutorial.description, builder: Text.new),
                ],
              ),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.save,
        icon: const Icon(Icons.bookmark_add_outlined),
        label: Text('Simpan + Catatan'.t),
      ),
    );
  }
}
