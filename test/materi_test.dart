import 'package:flutter_test/flutter_test.dart';
import 'package:limstore/app/data/categories.dart';
import 'package:limstore/app/data/local/materi_data_source.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('setiap kategori punya materi gosip yang lengkap', () async {
    final items = await MateriDataSource().list();
    expect(items.length, languages.length + frameworks.length);
    for (final item in items) {
      expect(item.isMateri, isTrue);
      expect(item.name, isNotEmpty);
      for (final part in ['## Kenalan dulu', '## Dramanya', '## PR buat kamu']) {
        expect(item.body, contains(part), reason: item.id);
      }
      expect('```'.allMatches(item.body).length.isEven, isTrue, reason: item.id);
    }
  });

  test('pencarian dan kategori menyaring materi', () async {
    expect((await MateriDataSource().list(category: 'python')).single.id, 'goding-python');
    expect(await MateriDataSource().list(query: 'tidak ada'), isEmpty);
  });
}
