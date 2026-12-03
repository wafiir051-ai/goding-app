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
  int _request = 0;

  @override
  void onInit() {
    super.onInit();
    debounce(query, (_) => load(), time: const Duration(milliseconds: 500));
    load();
  }

  Future<void> load() async {
    final request = ++_request;
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await _repository.search(query.value.trim());
      if (request == _request) meals.assignAll(result);
    } catch (_) {
      if (request == _request) errorMessage.value = 'Gagal memuat resep. Periksa koneksi internet.';
    } finally {
      if (request == _request) isLoading.value = false;
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
