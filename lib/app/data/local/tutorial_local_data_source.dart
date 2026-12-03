import 'package:hive_ce/hive.dart';

import '../models/tutorial_model.dart';

class TutorialLocalDataSource {
  static const _boxName = 'tutorial_cache';

  static Future<void> open() => Hive.openBox<List<dynamic>>(_boxName);

  Box<List<dynamic>> get _box => Hive.box<List<dynamic>>(_boxName);

  List<Tutorial>? list(String tag) => _box.get('list:$tag')?.cast<Tutorial>();

  Future<void> saveList(String tag, List<Tutorial> items) => _box.put('list:$tag', items);

  Tutorial? detail(String id) => _box.get('detail:$id')?.cast<Tutorial>().firstOrNull;

  Future<void> saveDetail(Tutorial item) => _box.put('detail:${item.id}', [item]);
}
