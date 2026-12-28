/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 8:41 PM
 ==================================================================
*/

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ApiStatus { loading, success, failure }

class TodoState {
  const TodoState({this.apiStatus = ApiStatus.loading, this.title = ''});

  final ApiStatus apiStatus;
  final String title;
}

class TodoController extends Notifier<TodoState> {
  @override
  TodoState build() {
    fetch();
    return const TodoState();
  }

  Future<void> fetch() async {
    state = const TodoState(); // loading

    try {
      final response = await Dio().get('https://dummyjson.com/todos/1');
      print(response.toString());

      if (response.statusCode == 200) {
        state = TodoState(
          apiStatus: ApiStatus.success,
          title: response.data['todo'] as String, // DummyJSON returns 'todo' instead of  'title'
        );
      }

      // ref.mounted = "is my controller still alive?"
      // While we wait, the user may press back.
      // autoDispose then destroys the controller.
      // Using state after that throws an error, so we stop here.
      // Check it after EVERY await, before using state or 4 ref.
      // It does not cancel the request, we just ignore the answer.
      if (!ref.mounted) return;

      if (response.statusCode == 200) {
        state = TodoState(
          apiStatus: ApiStatus.success,
          title: response.data['todo'] as String,        );

      } else {
        print('🔴 status: ${response.statusCode}');
        state = const TodoState(apiStatus: ApiStatus.failure);
      }
    } catch (e) {
      print('🔴 $e');
      if (!ref.mounted) return; // same check: we also waited before an error
      state = const TodoState(apiStatus: ApiStatus.failure);
    }
  }
}

final todoProvider = NotifierProvider.autoDispose<TodoController, TodoState>(
  TodoController.new,
);
