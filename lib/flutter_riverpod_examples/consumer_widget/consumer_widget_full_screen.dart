/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 22/12/2026 1:24 PM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Counts {
  const Counts({this.a = 0, this.b = 0,  this.c = 0 });

  final int a;
  final int b;
  final int c;

  Counts copyWith({int? a, int? b, int? c}) => Counts(a: a ?? this.a, b: b ?? this.b, c: c ?? this.c);
}

class CountController extends Notifier<Counts> {
  @override
  Counts build() => const Counts();

  void addA() => state = state.copyWith(a: state.a + 1);

  void addB() => state = state.copyWith(b: state.b + 1);
  void addC() => state = state.copyWith(c: state.c + 1);
}

final countsProvider = NotifierProvider<CountController, Counts>(
  CountController.new,
);

void main() =>
    runApp(const ProviderScope(child: MaterialApp(home: CountScreen())));

class CountScreen extends ConsumerWidget {
  const CountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = ref.watch(countsProvider.select((s) => s.a));
    final b = ref.watch(countsProvider.select((s) => s.b));
    final c = ref.watch(countsProvider.select((s) => s.c));
    print('🟢 SCREEN build');

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('A: $a'),
            ElevatedButton(
              onPressed: () => ref.read(countsProvider.notifier).addA(),
              child: const Text('Add A'),
            ),
            SizedBox(height: 30),
            Text('B: $b'),

            ElevatedButton(
              onPressed: () => ref.read(countsProvider.notifier).addB(),
              child: const Text('Add B'),
            ),

            SizedBox(height: 100),

            Text('c: $c'),

            ElevatedButton(
              onPressed: () => ref.read(countsProvider.notifier).addC(),
              child: const Text('Add c'),
            ),


            Consumer(
              builder: (context, reff, _) {
                var c = ref.watch(countsProvider.select((s) => s.c));
                print('🔵 c build');
                return Column(
                  children: [
                    Text('c: $c'),
                    ElevatedButton(
                      onPressed: () => ref.read(countsProvider.notifier).addC(),
                      child: const Text('Add c'),
                    ),
                  ],
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
