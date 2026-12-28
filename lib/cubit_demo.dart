/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 28/12/2026 8:05 AM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterState {
  final int count1;
  final int count2;

  const CounterState({this.count1 = 0, this.count2 = 0});

  CounterState copyWith({int? count1, int? count2}) {
    return CounterState(
      count1: count1 ?? this.count1,
      count2: count2 ?? this.count2,
    );
  }
}

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterState());

  void increment1() => emit(state.copyWith(count1: state.count1 + 1));
  void increment2() => emit(state.copyWith(count2: state.count2 + 1));
}

void main() => runApp(const MaterialApp(home: Home()));

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: const Text("counter")),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BlocBuilder<CounterCubit, CounterState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          Text("Counter 1: ${state.count1}",
                              style: const TextStyle(fontSize: 18)),
                          const SizedBox(height: 8),
                          Text("Counter 2: ${state.count2}",
                              style: const TextStyle(fontSize: 18)),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () =>
                            context.read<CounterCubit>().increment1(),
                        child: const Text("Increment 1"),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () =>
                            context.read<CounterCubit>().increment2(),
                        child: const Text("Increment 2"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      final counterCubit = context.read<CounterCubit>();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: counterCubit,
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
        child: BlocBuilder<CounterCubit, CounterState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Screen 1 - Counter 1: ${state.count1}",
                    style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text("Screen 1 - Counter 2: ${state.count2}",
                    style: const TextStyle(fontSize: 18)),
              ],
            );
          },
        ),
      ),
    );
  }
}
