
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. The Notifier
class Counter extends Notifier<int> {
  @override
  int build() => 5;

  void addCounter() => state++;

  void resetCounter() => ref.invalidateSelf(); // runs build() again
}

// 2. The Provider

void main() {
  runApp( ProviderScope(child: MaterialApp(home: CounterScreen())));
}

// 3. Example Screen
class CounterScreen extends StatelessWidget {
  final counterProvider = NotifierProvider<Counter, int>(Counter.new);

  CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter Example')),
      body: Center(
        child: Consumer(
          builder: (context, ref, child) {
            final count = ref.watch(counterProvider);
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$count',
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => ref.read(counterProvider.notifier).addCounter(),
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      onPressed: () => ref.read(counterProvider.notifier).resetCounter(),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset'),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
