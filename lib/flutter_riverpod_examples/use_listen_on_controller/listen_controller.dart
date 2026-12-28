/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 22/12/2026 1:03 PM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class CountController extends Notifier<int> {
  @override
  int build() => 0;

  void add() => state++;
}

final countProvider =
NotifierProvider.autoDispose<CountController, int>(CountController.new);



void main() {
  runApp(const ProviderScope(child: MaterialApp(home: CountScreen())));
}


class CountScreen extends ConsumerWidget {
  const CountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(countProvider);

    ref.listen(countProvider, (previous, next) {
      if (next == 5) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('You reached 5')));
      }
    });

    return Scaffold(
      body: Center(child: Text('$count')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(countProvider.notifier).add(),
        child: const Icon(Icons.add),
      ),
    );
  }
}