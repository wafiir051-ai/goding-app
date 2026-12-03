import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/markdown_translator.dart';
import '../services/translation_service.dart';

class Translated extends StatefulWidget {
  const Translated(this.text, {super.key, this.from = 'auto', this.markdown = false, required this.builder});

  final String text;
  final String from;
  final bool markdown;
  final Widget Function(String text) builder;

  @override
  State<Translated> createState() => _TranslatedState();
}

class _TranslatedState extends State<Translated> {
  Future<String>? _result;
  String _key = '';

  Future<String> _translate() {
    final service = TranslationService.to;
    final result = widget.markdown
        ? translateMarkdown(widget.text, (lines) => service.translateAll(lines, from: widget.from))
        : service.translate(widget.text, from: widget.from);
    return result.catchError((Object _) => widget.text);
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<TranslationService>()) return widget.builder(widget.text);
    final key = '${TranslationService.to.language.value}:${widget.text}';
    if (key != _key) {
      _key = key;
      _result = _translate();
    }
    return FutureBuilder<String>(
      key: ValueKey(_key),
      future: _result,
      builder: (_, snapshot) => widget.builder(snapshot.data ?? widget.text),
    );
  }
}
