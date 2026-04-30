import 'package:dio/dio.dart';
import 'package:riverpod_1/data/remote/response/universitas.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

final dio = Dio();

@riverpod
Future<Universitas> fetchUniversitas() async {
  final response = await dio.get(
    "http://universities.hipolabs.com/search?country=Indonesia",
  );
  return Universitas.fromJson(response.data[0]);
}
