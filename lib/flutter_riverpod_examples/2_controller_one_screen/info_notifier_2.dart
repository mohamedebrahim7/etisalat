/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 11:30 AM
 ==================================================================
*/
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'info_notifier_screen.dart';

// 1. the values
class Info2 {
  const Info2({this.count = 100, this.name = 'Kareem'});

  final int count;
  final String name;

  Info2 copyWith({int? count, String? name}) =>
      Info2(count: count ?? this.count, name: name ?? this.name);
}

// 2. the changes
class InfoNotifier2 extends Notifier<Info2> {
  @override
  Info2 build() {
    print('🔵 InfoNotifier2 CREATED');

    ref.onDispose(() {
      print('🔴 InfoNotifier2 DESTROYED');
    });

    return const Info2();
  }

  void changeNotfier2(){
    ref.read(infoProvider.notifier).renameFromNotfier1();
  }


  void add() => state = state.copyWith(count: state.count + 1);

  void rename() => state = state.copyWith(name: 'Ali');
}
