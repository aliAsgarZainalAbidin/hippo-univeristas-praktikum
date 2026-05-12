import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../view_models/universitas_view_model.dart';

class UniversitasScreen extends ConsumerWidget {
  const UniversitasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future.microtask(() => ref.read(universitasViewModelProvider.notifier));

    final state = ref.watch(universitasViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Universitas Riverpod"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () =>
                ref.read(universitasViewModelProvider.notifier).refresh(),
          ),
        ],
      ),
      body: state.when(
        data: (listUniv) => ListView.builder(
          itemCount: listUniv.length,
          itemBuilder: (context, index) {
            final univ = listUniv[index];
            return ListTile(
              title: Text(univ.name),
              subtitle: Text(univ.country),
              leading: CircleAvatar(child: Text("${index + 1}")),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Terjadi kesalahan: $err")),
      ),
    );
  }
}
