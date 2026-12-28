/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 22/12/2026 9:18 AM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

class RandomNumber extends AsyncNotifier<int> {
  @override
  Future<int> build() async {
    final res = await http.get(
      Uri.parse(
        'https://www.random.org/integers/?num=1&min=1&max=100&col=1&base=10&format=plain&rnd=new',
      ),
    );
    if (res.statusCode != 200) throw Exception('Failed');
    return int.parse(res.body.trim());
  }
}

final randomProvider = AsyncNotifierProvider<RandomNumber, int>(
  RandomNumber.new,
);

////////////////////////////////////////////////////////////////////////////

void main() => runApp(const ProviderScope(child: MaterialApp(home: Home())));

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final number = ref.watch(randomProvider);

    return Scaffold(
      body: Center(
        child: switch (number) {
          AsyncValue(isLoading: true) => const CircularProgressIndicator(),
          AsyncValue(:final error?) => Text('Error: $error'),
          AsyncValue(:final value?) => Text('$value'), _ => const SizedBox(),
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.invalidate(randomProvider), // new number
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
