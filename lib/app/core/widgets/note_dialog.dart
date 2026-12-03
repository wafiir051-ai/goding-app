import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/translation_service.dart';

Future<String?> showNoteDialog([String initial = '']) {
  var note = initial;
  return Get.dialog<String>(
    AlertDialog(
      title: Text('Catatan pribadi'.t),
      content: TextFormField(
        initialValue: initial,
        onChanged: (value) => note = value,
        autofocus: true,
        maxLines: 3,
        maxLength: 200,
        decoration: InputDecoration(hintText: 'Contoh: dipelajari akhir pekan'.t),
      ),
      actions: [
        TextButton(onPressed: () => Get.back<String>(), child: Text('Batal'.t)),
        TextButton(
          onPressed: () => Get.back(result: note.trim()),
          child: Text('Simpan'.t),
        ),
      ],
    ),
  );
}
