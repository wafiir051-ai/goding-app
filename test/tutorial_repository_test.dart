import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:limstore/app/data/local/tutorial_local_data_source.dart';
import 'package:limstore/app/data/models/tutorial_model.dart';
import 'package:limstore/app/data/remote/tutorial_remote_data_source.dart';
import 'package:limstore/app/data/repositories/tutorial_repository.dart';

class _Remote extends TutorialRemoteDataSource {
  _Remote() : super(Dio());
  bool offline = false;

  @override
  Future<List<Tutorial>> list(String tag) async {
    if (offline) throw const SocketException('offline');
    return const [Tutorial(id: '1', name: 'Flutter dasar'), Tutorial(id: '2', name: 'Dart lanjut')];
  }
}

void main() {
  test('cache dipakai saat offline, kategori sinkron dengan pencarian', () async {
    final directory = await Directory.systemTemp.createTemp();
    Hive.init(directory.path);
    Hive.registerAdapter(TutorialAdapter());
    await TutorialLocalDataSource.open();
    final remote = _Remote();
    final repository = TutorialRepository(remote, TutorialLocalDataSource());

    await repository.find();
    expect((await repository.find(category: 'dart', query: 'lanjut')).single.id, '2');
    remote.offline = true;
    expect(await repository.find(), hasLength(2));
    expect((await repository.find(query: 'flutter')).single.id, '1');
    expect(repository.find(category: 'python'), throwsA(isA<SocketException>()));
  });
}
