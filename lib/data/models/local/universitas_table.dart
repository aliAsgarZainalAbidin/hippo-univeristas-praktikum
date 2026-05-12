import 'package:drift/drift.dart';
import 'package:riverpod_1/data/models/remote/universitas_response.dart';
import 'package:riverpod_1/domain/entities/universitas.dart';

class UniversitasTabel extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn? get name => text()();
  TextColumn? get domains => text()();
  TextColumn? get webPages => text()();
  TextColumn? get country => text()();
  TextColumn? get alphaTwoCode => text()();
  TextColumn? get stateProvince => text()();

  UniversitasTabel({
    name,
    domains,
    webPages,
    country,
    alphaTwoCode,
    stateProvince,
  });

  factory UniversitasTabel.fromResponse(UniversitasResponse response) {
    return UniversitasTabel(
      name: response.name,
      domains: response.domains?.join(', '),
      webPages: response.webPages?.join(', '),
      country: response.country,
      alphaTwoCode: response.alphaTwoCode,
      stateProvince: response.stateProvince,
    );
  }
}
