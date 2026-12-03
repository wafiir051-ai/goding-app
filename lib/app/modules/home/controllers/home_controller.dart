import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/meal_model.dart';
import '../../../data/repositories/meal_repository.dart';

class HomeController extends GetxController {
  HomeController(this._repository);

  final MealRepository _repository;

  final searchController = TextEditingController();
  final meals = <Meal>[].obs;
  final query = ''.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final categories = <String>[].obs;
  final category = ''.obs;
  int _request = 0;

  @override
  void onInit() {
    super.onInit();
    debounce(query, (_) => load(), time: const Duration(milliseconds: 500));
    ever(category, (_) => load());
    load();
  }

  Future<void> load() async {
    final request = ++_request;
    isLoading.value = true;
    errorMessage.value = '';
    try {
      if (categories.isEmpty) _loadCategories();
      final result = await _repository.find(query: query.value.trim(), category: category.value);
      if (request == _request) meals.assignAll(result);
    } catch (_) {
      if (request == _request) errorMessage.value = 'Gagal memuat resep. Periksa koneksi internet.';
    } finally {
      if (request == _request) isLoading.value = false;
    }
  }

  Future<void> _loadCategories() async => categories.assignAll(await _repository.categories());

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
