import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_1/core/di/provider_setup.dart';
import 'package:riverpod_1/domain/entities/universitas.dart';

final universitasViewModelProvider =
    AsyncNotifierProvider<UniversitasViewModel, List<Universitas>>(
      UniversitasViewModel.new,
    );

class UniversitasViewModel extends AsyncNotifier<List<Universitas>> {
  @override
  FutureOr<List<Universitas>> build() async {
    return _fetchData();
  }

  Future<List<Universitas>> _fetchData() async {
    final repo = ref.read(universitasRepositoryProvider);
    return await repo.getUniversitas();
  }

  // Fungsi untuk Refresh
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchData());
  }
}
