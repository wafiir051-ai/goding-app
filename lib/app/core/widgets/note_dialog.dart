import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<String?> showNoteDialog([String initial = '']) {
  var note = initial;
  return Get.dialog<String>(
    AlertDialog(
      title: const Text('Catatan pribadi'),
      content: TextFormField(
        initialValue: initial,
        onChanged: (value) => note = value,
        autofocus: true,
        maxLines: 3,
        maxLength: 200,
        decoration: const InputDecoration(hintText: 'Contoh: masak untuk akhir pekan'),
      ),
      actions: [
        TextButton(onPressed: () => Get.back<String>(), child: const Text('Batal')),
        TextButton(
          onPressed: () => Get.back(result: note.trim()),
          child: const Text('Simpan'),
        ),
      ],
    ),
  );
}
