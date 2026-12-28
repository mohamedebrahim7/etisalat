/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 8:42 PM
 ==================================================================
*/
import 'package:etisalat/flutter_riverpod_examples/fetch_the_internet/todo_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MaterialApp(home: Home())));
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fetch')),
      body: Center(
        child: Consumer(
          builder: (context, ref, child) {
            final todo = ref.watch(todoProvider);

            switch (todo.apiStatus) {
              case ApiStatus.loading:
                return const CircularProgressIndicator();
              case ApiStatus.success:
                return Text(todo.title);
              case ApiStatus.failure:
                return ElevatedButton(
                  onPressed: () => ref.read(todoProvider.notifier).fetch(),
                  child: const Text('Retry'),
                );
            }
          },
        ),
      ),
    );
  }
}