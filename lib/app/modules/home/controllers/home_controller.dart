import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/tutorial_model.dart';
import '../../../data/repositories/tutorial_repository.dart';
import '../../../core/services/translation_service.dart';

class HomeController extends GetxController {
  HomeController(this._repository);

  final TutorialRepository _repository;

  final searchController = TextEditingController();
  final tutorials = <Tutorial>[].obs;
  final query = ''.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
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
      final result = await _repository.find(query: query.value.trim(), category: category.value);
      if (request == _request) tutorials.assignAll(result);
    } catch (_) {
      if (request == _request) errorMessage.value = 'Gagal memuat tutorial. Periksa koneksi internet.'.t;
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
