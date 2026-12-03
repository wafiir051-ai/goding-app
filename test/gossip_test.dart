import 'package:flutter_test/flutter_test.dart';
import 'package:limstore/app/data/categories.dart';
import 'package:limstore/app/data/gossip.dart';

void main() {
  test('semua kategori punya versi gosip', () {
    final tags = [...languages.values, ...frameworks.values];
    expect(tags.where((tag) => !gossip.containsKey(tag)), isEmpty);
  });

  test('artikel dipecah per bab tanpa memotong blok kode', () {
    final sections = splitSections('intro\n## A\n```bash\n# komentar\n```\n## B\nisi');
    expect(sections, ['intro', '## A\n```bash\n# komentar\n```', '## B\nisi']);
  });

  test('artikel tanpa tag yang dikenal tetap dapat gosip', () {
    expect(gossipFor('#career'), generalGossip);
    expect(gossipFor('#career #python'), gossip['python']);
  });
}
