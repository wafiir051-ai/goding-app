final _prefix = RegExp(r'^(\s*(?:#{1,6}|[-*+]|\d+\.|>)\s+)?(.*)$');

Future<String> translateMarkdown(String source, Future<String> Function(String) translate) async {
  final result = <String>[];
  var inCode = false;
  for (final line in source.split('\n')) {
    final trimmed = line.trimLeft();
    final fence = trimmed.startsWith('```') || trimmed.startsWith('~~~');
    if (fence) inCode = !inCode;
    if (fence || inCode || trimmed.isEmpty || RegExp(r'^(!\[|\{%|\||<| {4}|-{3,})').hasMatch(line)) {
      result.add(line);
      continue;
    }
    final match = _prefix.firstMatch(line)!;
    result.add('${match[1] ?? ''}${await translate(match[2]!)}');
  }
  return result.join('\n');
}
