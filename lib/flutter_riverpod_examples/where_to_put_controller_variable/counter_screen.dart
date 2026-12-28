/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 7:10 PM
 ==================================================================
*/
import 'package:etisalat/flutter_riverpod_examples/where_to_put_controller_variable/screen_b.dart';
import 'package:etisalat/flutter_riverpod_examples/where_to_put_controller_variable/screen_c.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MaterialApp(home: AScreen())));
}

// screen A: does not use the controller
class AScreen extends StatelessWidget {
  const AScreen({super.key});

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
            ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CScreen()),
              ),
              child: const Text('Go to c'),
            ),
          ],
        ),
      ),
    );
  }
}


