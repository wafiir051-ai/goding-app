import 'package:flutter_test/flutter_test.dart';
import 'package:limstore/app/data/categories.dart';
import 'package:limstore/app/data/gossip.dart';

void main() {
  test('semua kategori punya versi gosip', () {
    final tags = [...languages.values, ...frameworks.values];
    expect(tags.where((tag) => !gossip.containsKey(tag)), isEmpty);
  });
}
