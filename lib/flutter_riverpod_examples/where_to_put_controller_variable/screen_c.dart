/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 28/12/2026 8:45 AM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'counter_controller.dart';

class CScreen extends StatelessWidget {
  const CScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('C')),
      body: Center(
        child: Consumer(
          builder: (context, ref, child) => ElevatedButton(
            onPressed: () => ref.read(countProvider.notifier).add(),
            child: Text('Add: ${ref.watch(countProvider)}'),
          ),
        ),
      ),
    );
  }
}