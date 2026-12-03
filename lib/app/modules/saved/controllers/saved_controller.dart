import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/note_dialog.dart';
import '../../../data/models/saved_recipe_model.dart';
import '../../../data/repositories/saved_repository.dart';
import '../../../routes/app_routes.dart';
import '../../../core/services/translation_service.dart';

class SavedController extends GetxController {
  SavedController(this._repository);

  final SavedRepository _repository;

  final recipes = <SavedRecipe>[].obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;
  final _uid = AuthService.to.uid.value;

  String get email => AuthService.to.email.value;

  @override
  void onInit() {
    super.onInit();
    recipes.bindStream(
      _repository
          .watch(_uid)
          .map((items) {
            isLoading.value = false;
            return items;
          })
          .handleError((_) {
            isLoading.value = false;
            errorMessage.value = 'Gagal memuat catatan.'.t;
          }),
    );
  }

  Future<void> edit(SavedRecipe recipe) async {
    final note = await showNoteDialog(recipe.note);
    if (note == null) return;
    await _run(() => _repository.save(_uid, SavedRecipe(tutorial: recipe.tutorial, note: note)));
  }

  Future<void> delete(SavedRecipe recipe) => _run(() => _repository.delete(_uid, recipe.tutorial.id));

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } catch (_) {
      showMessage('Gagal'.t, 'Perubahan belum tersimpan. Coba lagi.'.t, error: true);
    }
  }

  Future<void> logout() async {
    Get.offAllNamed(Routes.login, arguments: Routes.home);
    await AuthService.to.logout();
  }
}
