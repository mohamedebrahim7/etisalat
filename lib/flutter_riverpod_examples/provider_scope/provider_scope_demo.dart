/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 28/12/2026 11:30 AM
 ==================================================================
*/


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. Define the Notifier class
class CounterNotifier extends Notifier<int> {
  @override
  int build() {
    // This replaces the initial value (0) from StateProvider
    return 0;
  }

  // Add custom methods to modify the state
  void increment() {
    state++;
  }

  void setValue(int newValue) {
    state = newValue;
  }
}

// 2. Expose it with NotifierProvider
final counterProvider = NotifierProvider<CounterNotifier, int>(() {
  return CounterNotifier();
});

////////////////////////////////////////////////////////
void main() {
  // 1. Create the ProviderContainer manually
  final container = ProviderContainer();

  // 2. You can read or modify providers OUTSIDE the widget tree
  container.read(counterProvider.notifier).state = 10;
  print('Initial value from container: ${container.read(counterProvider)}');

  // 3. Pass the container to the widget tree using UncontrolledProviderScope
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const MyApp(),
    ),
  );
}
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Reads the '10' that was set in main() via the container
    final count = ref.watch(counterProvider);

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Container + Scope')),
        body: Center(
          child: Text('Count: $count', style: const TextStyle(fontSize: 32)),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            ref.read(counterProvider.notifier).state++;
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
