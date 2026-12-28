/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 28/12/2026 8:45 AM
 ==================================================================
*/
// screen B: uses the controller
import 'package:etisalat/flutter_riverpod_examples/where_to_put_controller_variable/screen_c.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'counter_controller.dart';

class BScreen extends StatelessWidget {
  const BScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('B')),
      body: Center(
        child: Consumer(
          builder: (context, ref, child) => Column(
            children: [
              ElevatedButton(
                onPressed: () => ref.read(countProvider.notifier).add(),
                child: Text('Add: ${ref.watch(countProvider)}'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CScreen()),
                ),
                child: const Text('Go to c'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

