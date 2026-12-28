/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 1:40 PM
 ==================================================================
*/
import 'package:etisalat/flutter_riverpod_examples/explanation/cart_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartController extends Notifier<CartState> {
  // 1. start
  @override
  CartState build() => const CartState();

  // 2. change now
  void add(String item) {
    state = state.copyWith(items: [...state.items, item]);
  }

  // 3. change after waiting
  Future<void> save() async {
    state = state.copyWith(isSaving: true);

    try {
      await Future.delayed(const Duration(seconds: 2)); // your API
      if (!ref.mounted) return;
      state = state.copyWith(isSaving: false);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(isSaving: false, error: e.toString());
    }
  }
}