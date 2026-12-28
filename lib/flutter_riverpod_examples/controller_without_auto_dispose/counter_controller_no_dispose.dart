/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 4:48 PM
 ==================================================================
*/
// cart_controller.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';


// controller
class CountController extends Notifier<int> {
  @override
  int build() {
    print('🟢 CREATED');
    ref.onDispose(() => print('🔴 DESTROYED'));
    return 0;
  }

  void add() {
    state++;
    print('🔵 count = $state');
  }
}

final countProviderNoDispose =  NotifierProvider.autoDispose<CountController, int>(CountController.new);
