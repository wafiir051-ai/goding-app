import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils.dart';
import '../controllers/register_controller.dart';
import 'auth_form.dart';
import '../../../core/services/translation_service.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) => AuthForm(
    title: 'Daftar'.t,
    formKey: controller.formKey,
    children: [
      EmailField(controller: controller.emailController, validator: validateEmail),
      PasswordField(
        controller: controller.passwordController,
        validator: validatePassword,
        isHidden: controller.isHidden,
      ),
      PasswordField(
        controller: controller.confirmController,
        validator: controller.validateConfirm,
        isHidden: controller.isHidden,
        label: 'Konfirmasi kata sandi'.t,
      ),
      SubmitButton(label: 'Daftar'.t, isLoading: controller.isLoading, onPressed: controller.register),
    ],
  );
}
