/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 11:31 AM
 ==================================================================
*/
import 'package:etisalat/flutter_riverpod_examples/2_controller_one_screen/info_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller_without_auto_dispose/counter_controller_no_dispose.dart';
import 'info_notifier_2.dart';

final infoProvider = NotifierProvider.autoDispose<InfoNotifier, Info>(InfoNotifier.new);
final info2Provider = NotifierProvider.autoDispose<InfoNotifier2, Info2>(InfoNotifier2.new);


///////////////////////////////////////////////
void main() {
  runApp(const ProviderScope(child: MaterialApp(home: HomeScreen())));
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) =>  ProfileScreen()),
          ),
          child: const Text('Open profile'),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {

   ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          children: [
            Consumer(
              builder: (context, ref, child) {
                final info = ref.watch(infoProvider);
                return ElevatedButton(
                  onPressed: () => ref.read(infoProvider.notifier).add(),
                  child: Text('info1 ${info.name}: ${info.count}'),
                );
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                final info2 = ref.watch(info2Provider);
                return ElevatedButton(
                  onPressed: () => ref.read(info2Provider.notifier).rename(),
                  child: Text('info2 ${info2.name}: ${info2.count}'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}