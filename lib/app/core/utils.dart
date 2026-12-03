import 'services/translation_service.dart';

String? validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (email.isEmpty) return 'Email wajib diisi'.t;
  if (!RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$').hasMatch(email)) return 'Format email tidak valid';
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'Kata sandi wajib diisi'.t;
  if (value.length < 6) return 'Minimal 6 karakter'.t;
  return null;
}
