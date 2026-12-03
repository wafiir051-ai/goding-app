import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils.dart';
import '../controllers/login_controller.dart';
import 'auth_form.dart';
import '../../../core/services/translation_service.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) => AuthForm(
    title: 'Masuk'.t,
    formKey: controller.formKey,
    children: [
      EmailField(controller: controller.emailController, validator: validateEmail),
      PasswordField(
        controller: controller.passwordController,
        validator: validatePassword,
        isHidden: controller.isHidden,
      ),
      SubmitButton(label: 'Masuk'.t, isLoading: controller.isLoading, onPressed: controller.login),
      TextButton(onPressed: controller.openRegister, child: Text('Belum punya akun? Daftar'.t)),
    ],
  );
}
