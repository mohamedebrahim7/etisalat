/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 7:10 PM
 ==================================================================
*/
import 'package:etisalat/flutter_riverpod_examples/where_to_put_controller_variable/counter_controller.dart' hide CountController;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'counter_controller_no_dispose.dart';

void main() {
  runApp( ProviderScope(child: MaterialApp(home: AScreen())));
}

// screen A: does not use the controller
class AScreen extends StatelessWidget {

   AScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('A')),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) =>  BScreen()),
              ),
              child: const Text('Go to B'),
            )  ,
          ],
        ),
      ),
    );
  }
}

// screen B: uses the controller
class BScreen extends StatelessWidget {

   BScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('B')),
      body: Center(
        child: Consumer(
          builder: (context, ref, child) {
            final count = ref.watch(countProviderNoDispose);
            return Column(
            children: [
              ElevatedButton(
                onPressed: () => ref.read(countProviderNoDispose.notifier).add(),
                child: Text('Add: $count'),
              ),],
          );
          },
        ),
      ),
    );
  }
}


