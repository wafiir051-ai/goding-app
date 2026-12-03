final _prefix = RegExp(r'^(\s*(?:#{1,6}|[-*+]|\d+\.|>)\s+)?(.*)$');
final _skip = RegExp(r'^(!\[|\{%|\||<| {4}|-{3,})');

Future<String> translateMarkdown(String source, Future<List<String>> Function(List<String>) translate) async {
  final lines = source.split('\n');
  final targets = <int, RegExpMatch>{};
  var inCode = false;
  for (final (index, line) in lines.indexed) {
    final trimmed = line.trimLeft();
    final fence = trimmed.startsWith('```') || trimmed.startsWith('~~~');
    if (fence) inCode = !inCode;
    if (fence || inCode || trimmed.isEmpty || _skip.hasMatch(line)) continue;
    targets[index] = _prefix.firstMatch(line)!;
  }
  final results = await translate([for (final match in targets.values) match[2]!]);
  for (final (position, entry) in targets.entries.indexed) {
    lines[entry.key] = '${entry.value[1] ?? ''}${results[position]}';
  }
  return lines.join('\n');
}
