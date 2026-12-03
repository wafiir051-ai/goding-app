import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/note_dialog.dart';
import '../../../data/models/meal_model.dart';
import '../../../data/models/saved_recipe_model.dart';
import '../../../data/repositories/meal_repository.dart';
import '../../../data/repositories/saved_repository.dart';
import '../../../routes/app_routes.dart';

class DetailController extends GetxController {
  DetailController(this._meals, this._saved);

  final MealRepository _meals;
  final SavedRepository _saved;

  late final meal = (Get.arguments as Meal).obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (meal.value.instructions.isEmpty) fetch();
  }

  Future<void> fetch() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      meal.value = await _meals.detail(meal.value.id) ?? meal.value;
    } catch (_) {
      errorMessage.value = 'Gagal memuat detail resep.';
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
      await _saved.save(AuthService.to.uid.value, SavedRecipe(meal: meal.value, note: note));
      showMessage('Tersimpan', '${meal.value.name} masuk ke rencana masak');
    } catch (_) {
      showMessage('Gagal', 'Resep belum tersimpan. Coba lagi.', error: true);
    }
  }
}
