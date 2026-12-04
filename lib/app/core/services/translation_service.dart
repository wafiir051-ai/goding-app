import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'languages.dart';
import 'online_translator.dart';

final _ui = <String, String>{};

extension Translate on String {
  String get t => _ui[this] ?? this;
}

class TranslationService extends GetxService {
  static TranslationService get to => Get.find();

  TranslationService(this._prefs, {OnlineTranslator? online}) : _online = online ?? OnlineTranslator();

  final OnlineTranslator _online;

  static const _key = 'language';
  final SharedPreferences _prefs;

  late final language = (_prefs.getString(_key) ?? '').obs;
  final isBusy = false.obs;

  final _translators = <String, OnDeviceTranslator>{};
  late final _cache = _stored();

  static bool get isSupported => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> select(String code) async {
    isBusy.value = true;
    try {
      final ui = <String, String>{};
      if (code.isNotEmpty && code != 'id') {
        var results = await _bundled(code);
        if (results == null) {
          results = await translateAll(uiStrings, from: 'id', to: code);
          if (listEquals(results, uiStrings)) throw StateError('terjemahan menu gagal');
        }
        ui.addAll(Map.fromIterables(uiStrings, results));
      }
      if (isSupported && code.isNotEmpty) await _prepareOffline(code);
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

  static const bundledLanguages = {'en', 'ms', 'es', 'fr', 'ar', 'zh', 'ja'};

  Future<List<String>?> _bundled(String code) async {
    if (!bundledLanguages.contains(code)) return null;
    final lines = (await rootBundle.loadString('assets/bahasa/$code.txt')).trimRight().split('\n');
    return lines.length == uiStrings.length ? lines : null;
  }

  static const _cacheKey = 'translations';

  Map<String, String> _stored() {
    try {
      return Map<String, String>.from(jsonDecode(_prefs.getString(_cacheKey) ?? '{}') as Map);
    } catch (_) {
      return {};
    }
  }

  Future<void> _persist() async {
    if (_cache.length > 3000) _cache.clear();
    await _prefs.setString(_cacheKey, jsonEncode(_cache));
  }

  Future<String> translate(String text, {String from = 'en', String? to}) async {
    final target = to ?? language.value;
    if (target.isEmpty || target == from || text.trim().isEmpty) return text;
    final key = '$from>$target:$text';
    final cached = _cache[key];
    if (cached != null) return cached;
    final result = _cache[key] = await _translate(text, from, target);
    await _persist();
    return result;
  }

  Future<List<String>> translateAll(List<String> texts, {String from = 'auto', String? to}) async {
    final target = to ?? language.value;
    if (target.isEmpty || target == from) return texts;
    String key(String text) => '$from>$target:$text';
    final missing = texts.toSet().where((t) => t.trim().isNotEmpty && !_cache.containsKey(key(t)));

    final batches = <List<String>>[];
    var size = 0;
    for (final text in missing) {
      if (batches.isEmpty || size + text.length > 3000) {
        batches.add([]);
        size = 0;
      }
      batches.last.add(text);
      size += text.length;
    }

    for (final batch in batches) {
      try {
        await _translateBatch(batch, from, target, key);
      } catch (_) {
        await Future<void>.delayed(const Duration(seconds: 1));
        try {
          await _translateBatch(batch, from, target, key);
        } catch (error) {
          debugPrint('Satu paket terjemahan gagal: $error');
        }
      }
    }
    if (batches.isNotEmpty) await _persist();
    return [for (final text in texts) _cache[key(text)] ?? text];
  }

  Future<void> _translateBatch(
    List<String> batch,
    String from,
    String to,
    String Function(String) key,
  ) async {
    final parts = (await _translate(batch.join('\n'), from, to)).split('\n');
    for (var i = 0; i < batch.length; i++) {
      _cache[key(batch[i])] = parts.length == batch.length ? parts[i] : await _translate(batch[i], from, to);
    }
  }

  Future<String> _translate(String text, String from, String to) async {
    if (from == 'auto') {
      try {
        return await _online.translate(text, from, to);
      } catch (_) {
        if (!isSupported || to == 'en') rethrow;
        return _onDevice(text, 'en', to);
      }
    }
    if (isSupported) {
      try {
        return await _onDevice(text, from, to);
      } catch (error) {
        debugPrint('ML Kit gagal, pakai terjemahan online: $error');
      }
    }
    return _online.translate(text, from, to);
  }

  Future<String> _onDevice(String text, String from, String to) async =>
      (await _translator(from, to)).translateText(text);

  final downloadStatus = ''.obs;

  static const mainLanguages = ['id', 'ms', 'ar', 'zh', 'ja', 'es', 'fr'];

  Future<void> downloadAll([List<String>? only]) async {
    if (downloadStatus.isNotEmpty) return;
    final models = OnDeviceTranslatorModelManager();
    final codes = only ?? languageNames.keys.toList();
    var failed = 0;
    for (final (index, code) in codes.indexed) {
      downloadStatus.value = '${index + 1}/${codes.length}';
      try {
        if (!await models.isModelDownloaded(code) &&
            !await models.downloadModel(code, isWifiRequired: false)) {
          failed++;
        }
      } catch (_) {
        failed++;
      }
    }
    downloadStatus.value = '';
    if (failed > 0) throw StateError('$failed bahasa belum terunduh');
  }

  static const _offlineKey = 'offline_ready';

  Future<void> downloadAllOnce() async {
    if (!isSupported || (_prefs.getBool(_offlineKey) ?? false)) return;
    try {
      await downloadAll(mainLanguages);
      await _prefs.setBool(_offlineKey, true);
    } catch (error) {
      debugPrint('Unduhan bahasa dilanjutkan saat app dibuka lagi: $error');
    }
  }

  Future<void> _prepareOffline(String code) async {
    try {
      for (final from in {'id', 'en'}) {
        if (from != code) await _translator(from, code);
      }
    } catch (error) {
      debugPrint('Model offline belum terunduh: $error');
    }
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
