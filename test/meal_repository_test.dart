import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:limstore/app/data/local/meal_local_data_source.dart';
import 'package:limstore/app/data/models/meal_model.dart';
import 'package:limstore/app/data/remote/meal_remote_data_source.dart';
import 'package:limstore/app/data/repositories/meal_repository.dart';

class _Remote extends MealRemoteDataSource {
  _Remote() : super(Dio());
  bool offline = false;

  @override
  Future<List<Meal>> search(String query) async {
    if (offline) throw const SocketException('offline');
    return const [Meal(id: '1', name: 'Flan'), Meal(id: '2', name: 'Soto')];
  }

  @override
  Future<List<Meal>> byCategory(String category) => search('');
}

void main() {
  test('cache dipakai saat offline, kategori sinkron dengan pencarian', () async {
    final directory = await Directory.systemTemp.createTemp();
    Hive.init(directory.path);
    Hive.registerAdapter(MealAdapter());
    await MealLocalDataSource.open();
    final remote = _Remote();
    final repository = MealRepository(remote, MealLocalDataSource());

    await repository.find();
    expect((await repository.find(category: 'Dessert', query: 'fla')).single.name, 'Flan');
    remote.offline = true;
    expect(await repository.find(), hasLength(2));
    expect((await repository.find(query: 'soto')).single.name, 'Soto');
    expect(repository.find(category: 'Beef'), throwsA(isA<SocketException>()));
  });
}
