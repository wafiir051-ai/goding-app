import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showMessage(String title, String message, {bool error = false}) {
  Get.snackbar(
    title,
    message,
    backgroundColor: error ? const Color(0xFFB91C1C) : const Color(0xFF166534),
    colorText: Colors.white,
    margin: const EdgeInsets.all(16),
  );
}
