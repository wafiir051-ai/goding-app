import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'languages.dart';

final _ui = <String, String>{};

extension Translate on String {
  String get t => _ui[this] ?? this;
}

class TranslationService extends GetxService {
  static TranslationService get to => Get.find();

  TranslationService(this._prefs);

  static const _key = 'language';
  final SharedPreferences _prefs;

  late final language = (_prefs.getString(_key) ?? '').obs;
  final isBusy = false.obs;

  final _translators = <String, OnDeviceTranslator>{};
  final _cache = <String, String>{};

  static bool get isSupported => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> select(String code) async {
    isBusy.value = true;
    try {
      final ui = <String, String>{};
      if (code.isNotEmpty && code != 'id' && isSupported) {
        for (final text in uiStrings) {
          ui[text] = await translate(text, from: 'id', to: code);
        }
      } else if (code == 'id' && isSupported) {
        await _translator('en', code);
      }
      _ui
        ..clear()
        ..addAll(ui);
      language.value = code;
      await _prefs.setString(_key, code);
      await Get.forceAppUpdate();
    } finally {
      isBusy.value = false;
    }
  }

  Future<String> translate(String text, {String from = 'en', String? to}) async {
    final target = to ?? language.value;
    if (!isSupported || target.isEmpty || target == from || text.trim().isEmpty) return text;
    final key = '$from>$target:$text';
    return _cache[key] ??= await (await _translator(from, target)).translateText(text);
  }

  Future<OnDeviceTranslator> _translator(String from, String to) async {
    final existing = _translators['$from>$to'];
    if (existing != null) return existing;
    final models = OnDeviceTranslatorModelManager();
    for (final code in [from, to]) {
      if (!await models.isModelDownloaded(code)) {
        final done = await models.downloadModel(code, isWifiRequired: false);
        if (!done) throw StateError('model $code gagal diunduh');
      }
    }
    return _translators['$from>$to'] = OnDeviceTranslator(
      sourceLanguage: BCP47Code.fromRawValue(from)!,
      targetLanguage: BCP47Code.fromRawValue(to)!,
    );
  }

  @override
  void onClose() {
    for (final translator in _translators.values) {
      translator.close();
    }
    super.onClose();
  }
}
