import 'package:flutter_test/flutter_test.dart';
import 'package:limstore/app/data/models/tutorial_model.dart';

void main() {
  test('Tutorial.fromJson aman terhadap null dan dua bentuk tag', () {
    final item = Tutorial.fromJson({
      'id': 7,
      'title': 'Belajar',
      'tag_list': 'a, b',
      'tags': ['a', 'b'],
    });
    expect(item.id, '7');
    expect(item.category, '#a #b');
    expect(item.thumbnail, '');
    expect(item.author, '');
  });
}
