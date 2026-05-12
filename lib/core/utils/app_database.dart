import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:riverpod_1/data/models/local/universitas_table.dart';
import 'package:riverpod_1/data/sources/dao/universitas_dao.dart';
import 'package:riverpod_1/domain/entities/universitas.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [UniversitasTabel], daos: [UniversitasDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnections());

  Future<List<UniversitasTabelData>> get getAllUniversitas =>
      select(universitasTabel).get();

  @override
  int get schemaVersion => 1;
}

QueryExecutor _openConnections() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}
