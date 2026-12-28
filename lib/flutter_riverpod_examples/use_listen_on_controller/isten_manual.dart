/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 22/12/2026 2:02 PM
 ==================================================================
*/


/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 22/12/2026 2:02 PM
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


///////////////////////////////////////////////////////////

void main() =>
    runApp(const ProviderScope(child: MaterialApp(home: CountScreen())));


class CountScreen extends ConsumerStatefulWidget {
  const CountScreen({super.key});

  @override
  ConsumerState<CountScreen> createState() => _CountScreenState();
}

class _CountScreenState extends ConsumerState<CountScreen> {


  @override
  void initState() {
    super.initState();
    print('🔵 initState'); // once

    ref.listenManual(countProvider, (previous, next) {
      print('🔴 listen: $previous -> $next');
      if (next == 3) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('You reached 3')));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final count = ref.watch(countProvider);

    return Scaffold(
      body: Center(child: Text('$count')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(countProvider.notifier).add(),
        child: const Icon(Icons.add),
      ),
    );
  }
}