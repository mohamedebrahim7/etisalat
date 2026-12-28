/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 11:30 AM
 ==================================================================
*/
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. the values
class Info {
  const Info({this.count = 0, this.name = 'Mohamed'});

  //create another constructor with default values
  Info.ali({this.count = 10, this.name = 'Ali'});

  final int count;
  final String name;

  Info copyWith({int? count, String? name}) =>
      Info(count: count ?? this.count, name: name ?? this.name);
}

// 2. the changes
class InfoNotifier extends Notifier<Info> {
  @override
  Info build() {
    print('🔵 InfoNotifier CREATED');

    ref.onDispose(() {
      print('🔴 InfoNotifier DESTROYED');
    });

    return const Info();
  }

  void add() => state = state.copyWith(count: state.count + 1);

  void rename() => state = state.copyWith(name: 'rename to ahmed ');


  void renameFromNotfier1() => state = state.copyWith(name: 'rename to iqbal from notfier 1  ', count: 500);
}
