import 'package:drift/drift.dart';
import 'package:riverpod_1/core/utils/app_database.dart';
import 'package:riverpod_1/data/models/local/universitas_table.dart';
import 'package:riverpod_1/data/models/remote/universitas_response.dart';
import 'package:riverpod_1/data/sources/dao/universitas_dao.dart';
import 'package:riverpod_1/domain/entities/universitas.dart';

class UniversitasLocalDataSource {
  final UniversitasDao universitasDao;

  UniversitasLocalDataSource({required this.universitasDao});

  Future<void> saveUniversitas(
    List<UniversitasResponse> universitasList,
  ) async {
    final List<UniversitasTabelCompanion> universitasTabelList = universitasList
        .map((universitas) {
          return UniversitasTabelCompanion(
            name: Value(universitas.name ?? ""),
            country: Value(universitas.country ?? ""),
            webPages: Value(universitas.webPages!.join(', ')),
            domains: Value(universitas.domains!.join(', ')),
          );
        })
        .toList();
    await universitasDao.insertUniversitas(universitasTabelList);
  }

  Future<List<Universitas>> getUniversitas() async {
    final universitasTabelList = await universitasDao.getAllUniversitas();
    return universitasTabelList.map((universitasTabel) {
      return Universitas(
        name: universitasTabel.name,
        country: universitasTabel.country,
        webPages: universitasTabel.webPages,
        domains: universitasTabel.domains,
      );
    }).toList();
  }
}
