import 'package:riverpod_1/data/models/remote/universitas_response.dart';
import 'package:riverpod_1/data/sources/local/universitas_local_data_source.dart';
import 'package:riverpod_1/data/sources/remote/universitas_remote_data_source.dart';
import 'package:riverpod_1/domain/entities/universitas.dart';
import 'package:riverpod_1/domain/repositories/universitas_repository.dart';

class UniversitasRepositoryImpl implements UniversitasRepository {
  late final UniversitasRemoteDataSource remoteDataSource;
  late final UniversitasLocalDataSource localDataSource;

  UniversitasRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<Universitas>> getUniversitas() async {
    try {
      final response = await remoteDataSource.getUniversitas();
      await localDataSource.saveUniversitas(response);
      return await localDataSource.getUniversitas();
    } catch (e) {
      throw Exception('Failed to load universitas: $e');
    }
  }

  @override
  Future<Universitas> getUniversitasByName(String name) {
    // TODO: implement getUniversitasByName
    throw UnimplementedError();
  }
}
