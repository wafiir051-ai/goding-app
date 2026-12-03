import 'package:flutter_test/flutter_test.dart';
import 'package:limstore/app/core/services/markdown_translator.dart';

void main() {
  test('kode dan tanda markdown tidak ikut diterjemahkan', () async {
    final result = await translateMarkdown(
      '## Title\n\n- item\n```dart\nvar a = 1;\n```\n![x](y.png)\ntext',
      (lines) async => [for (final line in lines) line.toUpperCase()],
    );
    expect(result, '## TITLE\n\n- ITEM\n```dart\nvar a = 1;\n```\n![x](y.png)\nTEXT');
  });
}
