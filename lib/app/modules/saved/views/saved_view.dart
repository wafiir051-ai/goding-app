import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../home/views/tutorial_card.dart';
import '../controllers/saved_controller.dart';
import '../../../core/services/translation_service.dart';
import '../../../core/widgets/translated.dart';

class SavedView extends GetView<SavedController> {
  const SavedView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Tersimpan'.t)),
    body: Column(
      children: [
        ListTile(
          leading: const Icon(Icons.account_circle_outlined),
          title: Text(controller.email),
          trailing: TextButton(onPressed: controller.logout, child: Text('Logout'.t)),
        ),
        Expanded(child: Obx(_content)),
      ],
    ),
  );

  Widget _content() {
    if (controller.errorMessage.isNotEmpty) return Center(child: Text(controller.errorMessage.value));
    final recipes = controller.recipes.toList();
    if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
    if (recipes.isEmpty) return Center(child: Text('Belum ada tutorial tersimpan.'.t));
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: recipes.length,
      itemBuilder: (_, index) {
        final recipe = recipes[index];
        return Card(
          child: ListTile(
            onTap: () => Get.toNamed(Routes.detail, arguments: recipe.tutorial),
            leading: TutorialImage(recipe.tutorial.thumbnail, width: 56, height: 56),
            title: Translated(recipe.tutorial.name, from: recipe.tutorial.sourceLanguage, builder: Text.new),
            subtitle: Text(recipe.note.isEmpty ? 'Tanpa catatan'.t : recipe.note),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Ubah catatan'.t,
                  onPressed: () => controller.edit(recipe),
                  icon: const Icon(Icons.edit_outlined),
                ),
                IconButton(
                  tooltip: 'Hapus'.t,
                  onPressed: () => controller.delete(recipe),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
