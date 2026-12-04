import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/languages.dart';
import '../services/translation_service.dart';
import 'app_snackbar.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) => Obx(
    () => TranslationService.to.isBusy.value
        ? const Padding(
            padding: EdgeInsets.all(14),
            child: SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)),
          )
        : IconButton(
            tooltip: 'Pilih bahasa'.t,
            icon: const Icon(Icons.translate),
            onPressed: () => _open(context),
          ),
  );

  void _open(BuildContext context) => Get.bottomSheet(
    backgroundColor: Theme.of(context).colorScheme.surface,
    Material(
      type: MaterialType.transparency,
      child: ListView(
        children: [
          if (TranslationService.isSupported)
            Obx(
              () => ListTile(
                leading: const Icon(Icons.download_for_offline_outlined),
                title: Text('Unduh semua bahasa (offline)'.t),
                subtitle: Text(
                  TranslationService.to.downloadStatus.isEmpty
                      ? '± 2 GB, Wi-Fi'
                      : TranslationService.to.downloadStatus.value,
                ),
                onTap: _downloadAll,
              ),
            ),
          for (final entry in {
            '': 'Asli (tanpa terjemahan)'.t,
            'id': languageNames['id']!,
            ...languageNames,
          }.entries)
            ListTile(
              title: Text(entry.value),
              trailing: TranslationService.to.language.value == entry.key ? const Icon(Icons.check) : null,
              onTap: () => _select(entry.key),
            ),
        ],
      ),
    ),
  );

  Future<void> _downloadAll() async {
    try {
      await TranslationService.to.downloadAll();
      showMessage('Berhasil'.t, 'Semua bahasa siap dipakai offline'.t);
    } catch (_) {
      showMessage('Gagal'.t, 'Sebagian bahasa belum terunduh. Periksa Wi-Fi dan ruang HP.'.t, error: true);
    }
  }

  Future<void> _select(String code) async {
    Get.back<void>();
    try {
      await TranslationService.to.select(code);
    } catch (_) {
      showMessage('Gagal'.t, 'Terjemahan belum bisa diunduh. Periksa internet.'.t, error: true);
    }
  }
}
