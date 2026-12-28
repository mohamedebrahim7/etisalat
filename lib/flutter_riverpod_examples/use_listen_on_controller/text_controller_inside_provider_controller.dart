/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 22/12/2026 1:10 PM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NameController extends Notifier<String> {
  late TextEditingController textController;

  @override
  String build() {
    textController = TextEditingController();
    ref.onDispose(textController.dispose);
    return ''; // saved name
  }

  void reset() {
    textController.clear();
    state = '';
  }

  void save() {
    final name = textController.text.trim();
    if (name.isEmpty) {
      _show('Write your name');
      return;
    }
    state = name;
    _show('Saved');
  }

  void _show(String text) {
    messengerKey.currentState?.showSnackBar(SnackBar(content: Text(text)));
  }
}

final messengerKey = GlobalKey<ScaffoldMessengerState>();
final nameProvider = NotifierProvider.autoDispose<NameController, String>(
  NameController.new,
);

///////////////////////////////////////////////////////////////////////

void main() {
  runApp(
    ProviderScope(
      child: MaterialApp(
        scaffoldMessengerKey: messengerKey,
        home: const Name1Screen(),
      ),
    ),
  );
}

class NameScreen extends ConsumerWidget {
  const NameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedName = ref.watch(nameProvider);
    final controller = ref.read(nameProvider.notifier);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: controller.textController),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: controller.save,
              child: const Text('Save'),
            ),
            const SizedBox(height: 16),
            Text('Name: $savedName'),
          ],
        ),
      ),
    );
  }
}

class Name1Screen extends StatelessWidget {
  const Name1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer(
          builder: (context, ref, child) {
            final savedName = ref.watch(nameProvider);
            final controller = ref.read(nameProvider.notifier);

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                TextField(controller: controller.textController),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.save,
                  child: const Text('Save'),
                ),
                ElevatedButton(
                  onPressed: controller.reset,
                  child: const Text('reset'),
                ),
                const SizedBox(height: 16),
                Text('Name: $savedName'),
              ],
            );
            /*ElevatedButton(
              onPressed: () => ref.read(infoProvider.notifier).add(),
              child: Text('info1 ${info.name}: ${info.count}'),
            );*/
          },
        ),
      ),
    );
  }
}
