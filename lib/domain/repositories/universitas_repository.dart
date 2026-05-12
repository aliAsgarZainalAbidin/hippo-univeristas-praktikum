import 'package:riverpod_1/data/models/remote/universitas_response.dart';
import 'package:riverpod_1/domain/entities/universitas.dart';

abstract class UniversitasRepository {
  Future<List<Universitas>> getUniversitas();
  Future<Universitas> getUniversitasByName(String name);
}
