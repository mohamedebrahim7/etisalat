/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 22/12/2026 1:25 PM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

class Counts {
  const Counts({this.a = 0, this.b = 0});

  final int a;
  final int b;

  Counts copyWith({int? a, int? b}) => Counts(a: a ?? this.a, b: b ?? this.b);
}

class CountController extends Notifier<Counts> {
  @override
  Counts build() => const Counts();

  void addA() => state = state.copyWith(a: state.a + 1);

  void addB() => state = state.copyWith(b: state.b + 1);
}

final countsProvider = NotifierProvider<CountController, Counts>(
  CountController.new,
);

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

void main() =>
    runApp(const ProviderScope(child: MaterialApp(home: CountScreen())));

class CountScreen extends StatelessWidget {
  const CountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print('SCREEN build');

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer(
              builder: (context, ref, _) {
                final a = ref.watch(countsProvider.select((s) => s.a));
                print('🔴 A build');
                return Text('A: $a');
              },
            ),
            Consumer(
              builder: (context, ref, _) {
                return ElevatedButton(
                  onPressed: () {
                    ref.watch(countsProvider.notifier).addA();
                  },
                  child: Text('add a using counsmer'),
                );
              },
            ),
            ElevatedButton(
              onPressed: () {
                ProviderScope.containerOf(
                  context,
                  listen: false,
                ).read(countsProvider.notifier).addA();
              },
              child: const Text('Add A'),
            ),
            ElevatedButton(
              onPressed: () => context.read(countsProvider.notifier).addA(),
              child: const Text('Add A'),
            ),
          ],
        ),
      ),
    );
  }
}

//Make it short once, with an extension:

extension ReadProvider on BuildContext {
  T read<T>(ProviderListenable<T> provider) =>
      ProviderScope.containerOf(this, listen: false).read(provider);
}
