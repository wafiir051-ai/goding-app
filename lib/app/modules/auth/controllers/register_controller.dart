import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/services/translation_service.dart';

class RegisterController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final isLoading = false.obs;
  final isHidden = true.obs;

  String? validateConfirm(String? value) =>
      value == passwordController.text ? null : 'Konfirmasi kata sandi tidak sama'.t;

  Future<void> register() async {
    if (isLoading.value || !formKey.currentState!.validate()) return;
    isLoading.value = true;
    try {
      await AuthService.to.register(emailController.text, passwordController.text);
      Get.closeAllSnackbars();
      Get.back(result: true);
    } catch (e) {
      showMessage('Gagal Daftar'.t, AuthService.errorMessage(e), error: true);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.onClose();
  }
}
