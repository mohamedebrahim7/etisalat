/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 28/12/2026 8:01 AM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterNotifier extends ChangeNotifier {
  int count = 0;

  void increment() {
    count++;
    notifyListeners();
  }
}

void main() {
  runApp(const MaterialApp(home: Home()));
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterNotifier(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: const Text("counter")),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Consumer<CounterNotifier>(
                    builder: (context, counter, child) =>
                        Text("${counter.count}"),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      final counterNotifier = context.read<CounterNotifier>();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChangeNotifierProvider.value(
                            value: counterNotifier,
                            child: const Screen1(),
                          ),
                        ),
                      );
                    },
                    child: const Text("Go to Screen 1"),
                  ),
                ],
              ),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => context.read<CounterNotifier>().increment(),
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Screen 1")),
      body: Center(
        child: Consumer<CounterNotifier>(
          builder: (context, counter, child) =>
              Text("Count in Screen 1: ${counter.count}"),
        ),
      ),
    );
  }
}
