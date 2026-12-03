import 'package:flutter/services.dart';

import '../categories.dart';
import '../models/tutorial_model.dart';

class MateriDataSource {
  MateriDataSource([AssetBundle? bundle]) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<Tutorial> byTag(String tag) async {
    final source = await _bundle.loadString('assets/materi/$tag.md');
    final end = source.indexOf('\n');
    return Tutorial(
      id: '${Tutorial.materiPrefix}$tag',
      name: source.substring(2, end).trim(),
      category: '#$tag',
      thumbnail: '${Tutorial.coverPrefix}$tag',
      author: 'Goding',
      body: source.substring(end).trim(),
    );
  }

  Future<List<Tutorial>> list({String category = '', String query = ''}) async {
    final all = [...languages.values, ...frameworks.values];
    final tags = category.isEmpty ? all : all.where((tag) => tag == category);
    final text = query.toLowerCase();
    final items = await Future.wait(tags.map(byTag));
    return items.where((e) => '${e.name} ${e.category}'.toLowerCase().contains(text)).toList();
  }
}
