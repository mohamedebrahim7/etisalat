import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Simple Counter Provider using ChangeNotifier
class CounterProvider extends ChangeNotifier {
  int _count = 0;
  int _count2 = 4;

  int get count => _count;
  int get count2 => _count2;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count2 = 0;
    notifyListeners();
  }


  void increment2() {
    _count2++;
    notifyListeners();
  }

  void decrement2() {
    _count2--;
    notifyListeners();
  }

  void reset2() {
    _count2 = 0;
    notifyListeners();
  }
}


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: ProviderExampleScreen(),
    );
  }
}
/// Provider Example Screen
class ProviderExampleScreen extends StatelessWidget {
  const ProviderExampleScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: const ProviderExampleContent(),
    );
  }
}

class ProviderExampleContent extends StatelessWidget {
  const ProviderExampleContent({super.key});

  @override
  Widget build(BuildContext context) {
    print('🟢Building ProviderExampleContent');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider Example'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Counter Value:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            // Consumer rebuilds only the Text widget when counter updates
            Selector<CounterProvider, int>(
              selector: (context, provider) => provider.count, // Select only counter2
              builder: (context, counter2, child) {
                print("🔴 rebuild for counter 1 only");
                return Text(
                  '$counter2',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                );
              },
            ) ,
            Selector<CounterProvider, int>(
              selector: (context, provider) => provider.count2, // Select only counter2
              builder: (context, counter2, child) {
                print("⏺  rebuild for counter 2 only");
                return Text(
                  '$counter2',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: 'decrement_btn',
                  onPressed: () {
                    context.read<CounterProvider>().decrement();
                  },
                  tooltip: 'Decrement',
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'reset_btn',
                  onPressed: () {
                    context.read<CounterProvider>().reset();
                  },
                  tooltip: 'Reset',
                  child: const Icon(Icons.refresh),
                ),
                const SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'increment_btn',
                  onPressed: () {
                    context.read<CounterProvider>().increment();
                  },
                  tooltip: 'Increment',
                  child: const Icon(Icons.add),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: 'decrement_btn',
                  onPressed: () {
                    context.read<CounterProvider>().decrement2();
                  },
                  tooltip: 'Decrement',
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'reset_btn',
                  onPressed: () {
                    context.read<CounterProvider>().reset2();
                  },
                  tooltip: 'Reset',
                  child: const Icon(Icons.refresh),
                ),
                const SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'increment_btn',
                  onPressed: () {
                    context.read<CounterProvider>().increment2();
                  },
                  tooltip: 'Increment',
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
