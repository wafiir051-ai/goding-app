import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/translation_service.dart';
import '../../../core/widgets/language_button.dart';

class AuthForm extends StatelessWidget {
  const AuthForm({super.key, required this.title, required this.formKey, required this.children});

  final String title;
  final GlobalKey<FormState> formKey;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(actions: const [LanguageButton()]),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Center(child: ClipOval(child: Image.asset('assets/images/logo.png', width: 96, height: 96))),
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              ...children,
            ],
          ),
        ),
      ),
    ),
  );
}

class EmailField extends StatelessWidget {
  const EmailField({super.key, required this.controller, required this.validator});

  final TextEditingController controller;
  final FormFieldValidator<String> validator;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    validator: validator,
    keyboardType: TextInputType.emailAddress,
    autofillHints: [AutofillHints.email],
    decoration: InputDecoration(labelText: 'Email'.t, prefixIcon: const Icon(Icons.mail_outline)),
  );
}

class PasswordField extends StatelessWidget {
  const PasswordField({
    super.key,
    required this.controller,
    required this.validator,
    required this.isHidden,
    this.label,
  });

  final TextEditingController controller;
  final FormFieldValidator<String> validator;
  final RxBool isHidden;
  final String? label;

  @override
  Widget build(BuildContext context) => Obx(
    () => TextFormField(
      controller: controller,
      validator: validator,
      obscureText: isHidden.value,
      decoration: InputDecoration(
        labelText: label ?? 'Kata sandi'.t,
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          tooltip: isHidden.value ? 'Tampilkan sandi'.t : 'Sembunyikan sandi'.t,
          onPressed: isHidden.toggle,
          icon: Icon(isHidden.value ? Icons.visibility_off : Icons.visibility),
        ),
      ),
    ),
  );
}

class SubmitButton extends StatelessWidget {
  const SubmitButton({super.key, required this.label, required this.isLoading, required this.onPressed});

  final String label;
  final RxBool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Obx(
    () => FilledButton(
      onPressed: isLoading.value ? null : onPressed,
      child: isLoading.value
          ? const SizedBox.square(dimension: 22, child: CircularProgressIndicator(strokeWidth: 2))
          : Text(label),
    ),
  );
}
