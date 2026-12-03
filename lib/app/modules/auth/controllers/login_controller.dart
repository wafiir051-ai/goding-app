import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../../../core/services/translation_service.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;
  final isHidden = true.obs;

  Future<void> login() async {
    if (isLoading.value || !formKey.currentState!.validate()) return;
    isLoading.value = true;
    try {
      await AuthService.to.login(emailController.text, passwordController.text);
      _finish();
    } catch (e) {
      showMessage('Gagal Masuk'.t, AuthService.errorMessage(e), error: true);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loginWithGoogle() async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      await AuthService.to.loginWithGoogle();
      _finish();
    } catch (e) {
      if (!AuthService.isCancelled(e)) {
        showMessage('Gagal Masuk'.t, AuthService.errorMessage(e), error: true);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> openRegister() async {
    final registered = await Get.toNamed(Routes.register);
    if (registered == true) _finish();
  }

  void _finish() {
    final next = Get.arguments;
    if (next is String) {
      Get.offNamed(next);
    } else {
      Get.closeAllSnackbars();
      Get.back(result: true);
    }
    showMessage('Berhasil'.t, 'Selamat datang di Goding'.t);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
