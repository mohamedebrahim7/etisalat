/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 1:34 PM
 ==================================================================
*/
class CartState {
  /* Why final? You can't edit the box. You make a new one, so Riverpod sees the change.
      state.isSaving = true;                  // ❌ error
      state = state.copyWith(isSaving: true); // ✅
*/
  // 1. fields: what the screen needs
  final List<String> items;
  final bool isSaving;
  final String? error;

  // 2. constructor: start values
  const CartState({this.items = const [], this.isSaving = false, this.error});

  // 3. getter: calculated, not saved
  int get total => items.length;

  // 4. copyWith: copy, change some
  CartState copyWith({List<String>? items, bool? isSaving, String? error}) =>
      CartState(
        items: items ?? this.items,
        isSaving: isSaving ?? this.isSaving,
        error: error,
      );
}
