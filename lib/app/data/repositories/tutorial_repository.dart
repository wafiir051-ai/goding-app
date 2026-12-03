import '../local/tutorial_local_data_source.dart';
import '../models/tutorial_model.dart';
import '../remote/tutorial_remote_data_source.dart';

class TutorialRepository {
  TutorialRepository(this._remote, this._local);

  final TutorialRemoteDataSource _remote;
  final TutorialLocalDataSource _local;

  final _loaded = <String, List<Tutorial>>{};

  Future<List<Tutorial>> find({String query = '', String category = ''}) async {
    final loaded = _loaded[category];
    if (query.isNotEmpty && loaded != null) return _match(loaded, query);
    try {
      final items = await _remote.list(category);
      _loaded[category] = items;
      await _local.saveList(category, items);
      return _match(items, query);
    } catch (_) {
      final cached = _local.list(category);
      if (cached == null) rethrow;
      return _match(cached, query);
    }
  }

  List<Tutorial> _match(List<Tutorial> items, String query) {
    final text = query.toLowerCase();
    return items.where((e) => '${e.name} ${e.description}'.toLowerCase().contains(text)).toList();
  }

  Future<Tutorial> detail(String id) async {
    try {
      final item = await _remote.detail(id);
      await _local.saveDetail(item);
      return item;
    } catch (_) {
      final cached = _local.detail(id);
      if (cached == null) rethrow;
      return cached;
    }
  }
}
