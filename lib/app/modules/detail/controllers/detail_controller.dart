import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/note_dialog.dart';
import '../../../data/models/tutorial_model.dart';
import '../../../data/models/saved_recipe_model.dart';
import '../../../data/repositories/tutorial_repository.dart';
import '../../../data/repositories/saved_repository.dart';
import '../../../routes/app_routes.dart';
import '../../../core/services/translation_service.dart';

class DetailController extends GetxController {
  DetailController(this._tutorials, this._saved);

  final TutorialRepository _tutorials;
  final SavedRepository _saved;

  late final tutorial = (Get.arguments as Tutorial).obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (tutorial.value.body.isEmpty) fetch();
  }

  Future<void> fetch() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      tutorial.value = await _tutorials.detail(tutorial.value.id);
    } catch (_) {
      errorMessage.value = 'Gagal memuat isi tutorial.'.t;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> save() async {
    if (!AuthService.to.isLoggedIn.value) {
      final loggedIn = await Get.toNamed(Routes.login);
      if (loggedIn != true) return;
    }
    final note = await showNoteDialog();
    if (note == null) return;
    try {
      await _saved.save(AuthService.to.uid.value, SavedRecipe(tutorial: tutorial.value, note: note));
      showMessage('Tersimpan'.t, '${tutorial.value.name}: ${'Tersimpan di daftar belajar'.t}');
    } catch (_) {
      showMessage('Gagal'.t, 'Tutorial belum tersimpan. Coba lagi.'.t, error: true);
    }
  }
}
