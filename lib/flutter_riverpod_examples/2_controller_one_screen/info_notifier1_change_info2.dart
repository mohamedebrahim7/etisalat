/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 28/12/2026 4:12 PM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- Notifier 1 ---
class NotifierA extends Notifier<int> {
  @override
  int build() => 10;

  void increment() => state++;

  /// Access NotifierB using `ref` and change NotifierB from NotifierA
  void changeNotifierB() {
    // 1. Read current value of NotifierB
    final currentB = ref.read(notifierBProvider);

    // 2. Change NotifierB state by calling its method
    ref.read(notifierBProvider.notifier).setValue(currentB + 50);

    // 3. Update NotifierA's own state
    state += 5;
  }
}

// --- Notifier 2 ---
class NotifierB extends Notifier<int> {
  @override
  int build() => 100;

  void setValue(int newValue) => state = newValue;
}

// --- Top-level Providers ---
final notifierAProvider =
    NotifierProvider.autoDispose<NotifierA, int>(NotifierA.new);

final notifierBProvider =
    NotifierProvider.autoDispose<NotifierB, int>(NotifierB.new);

// --- Main App & Screen ---
void main() =>
    runApp(const ProviderScope(child: MaterialApp(home: CounterScreen())));

class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final valA = ref.watch(notifierAProvider);
    final valB = ref.watch(notifierBProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Accessing Notifier B from Notifier A')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Notifier A Value: $valA',
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Notifier B Value: $valB',
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Call method on Notifier A, which internally accesses and modifies Notifier B
                ref.read(notifierAProvider.notifier).changeNotifierB();
              },
              child: const Text('Change Notifier B from Notifier A'),
            ),
          ],
        ),
      ),
    );
  }
}
