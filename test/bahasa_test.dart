import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:limstore/app/core/services/languages.dart';
import 'package:limstore/app/core/services/online_translator.dart';
import 'package:limstore/app/core/services/translation_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Counting extends OnlineTranslator {
  int calls = 0;

  @override
  Future<String> translate(String text, String from, String to) async {
    calls++;
    return '$to:$text';
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('menu offline lengkap untuk tiap bahasa bawaan', () async {
    for (final code in TranslationService.bundledLanguages) {
      final lines = (await rootBundle.loadString('assets/bahasa/$code.txt')).trimRight().split('\n');
      expect(lines.length, uiStrings.length, reason: code);
      expect(lines.where((line) => line.trim().isEmpty), isEmpty, reason: code);
    }
  });

  test('hasil terjemahan tersimpan dan tidak diminta ulang', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final first = _Counting();
    await TranslationService(prefs, online: first).translate('Hello', from: 'auto', to: 'de');
    final second = _Counting();
    final result = await TranslationService(prefs, online: second).translate('Hello', from: 'auto', to: 'de');
    expect(result, 'de:Hello');
    expect(second.calls, 0);
  });
}
