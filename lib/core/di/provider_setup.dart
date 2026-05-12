import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_1/core/utils/app_database.dart';
import 'package:riverpod_1/core/utils/dio_client.dart';
import 'package:riverpod_1/data/repositories/universitas_repository_impl.dart';
import 'package:riverpod_1/data/sources/dao/universitas_dao.dart';
import 'package:riverpod_1/data/sources/local/universitas_local_data_source.dart';
import 'package:riverpod_1/data/sources/remote/universitas_remote_data_source.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final universitasRemoteDataSourceProvider =
    Provider<UniversitasRemoteDataSource>(
      (ref) => UniversitasRemoteDataSource(ref.watch(dioProvider)),
    );

final universitasRepositoryProvider = Provider<UniversitasRepositoryImpl>(
  (ref) => UniversitasRepositoryImpl(
    remoteDataSource: ref.watch(universitasRemoteDataSourceProvider),
    localDataSource: ref.watch(universitasLocalDataSourceProvider),
  ),
);

final universitasDaoProvider = Provider<UniversitasDao>((ref) {
  return UniversitasDao(ref.watch(appDatabaseProvider));
});

final appDatabaseProvider = Provider<AppDatabase>((ref) => AppDatabase());

final universitasLocalDataSourceProvider = Provider<UniversitasLocalDataSource>(
  (ref) {
    return UniversitasLocalDataSource(
      universitasDao: ref.watch(universitasDaoProvider),
    );
  },
);
