import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final counterProvider = StateProvider((ref) => 0);
//final counterProvier = 0;

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef referece) {
    final counter = referece.watch(counterProvider);
    final counterReader = referece.read(counterProvider.notifier);

    return Scaffold(
      body: Container(
        color: Colors.amber,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Hello World! $counter kali!'),
            ElevatedButton(
              onPressed: () => counterReader.state++,
              child: const Text('Click me'),
            ),
          ],
        ),
      ),
    );
  }
}

// final counterProvider = StateProvider<int>((ref) => 0);

// class CounterPage extends ConsumerWidget {
//   const CounterPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final counter = ref.watch(counterProvider);
//     final counterReader = ref.read(counterProvider.notifier);
//     return Scaffold(
//       body: Container(
//         color: Colors.amber,
//         width: double.infinity,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('Hello World! $counter kali!'),
//             ElevatedButton(
//               onPressed: () => counterReader.state++,
//               child: const Text('Click me'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
