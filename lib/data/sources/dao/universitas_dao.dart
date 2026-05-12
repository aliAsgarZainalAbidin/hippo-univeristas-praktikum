import 'package:drift/drift.dart';
import 'package:riverpod_1/core/utils/app_database.dart';
import 'package:riverpod_1/data/models/local/universitas_table.dart';

part 'universitas_dao.g.dart';

@DriftAccessor(tables: [UniversitasTabel])
class UniversitasDao extends DatabaseAccessor<AppDatabase>
    with _$UniversitasDaoMixin {
  UniversitasDao(super.attachedDatabase);

  Future<List<UniversitasTabelData>> getAllUniversitas() =>
      select(universitasTabel).get();

  Future<void> insertUniversitas(
    List<UniversitasTabelCompanion> universitas,
  ) async {
    await batch(
      (batch) => batch.insertAllOnConflictUpdate(universitasTabel, universitas),
    );
  }
}
