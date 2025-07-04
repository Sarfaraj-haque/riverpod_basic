import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/item_model.dart';

final curdProvider = StateNotifierProvider<CurdOp, List<Items>>(
  (ref) => CurdOp(),
);

class CurdOp extends StateNotifier<List<Items>> {
  CurdOp() : super([]);

  void addItem(String name) {
    final newItems = Items(id: DateTime.now().toString(), name: name);
    state.add(newItems);
    state = state.toList();
  }

  void deleteItem(String id) {
    state.removeWhere((element) => element.id == id);
    state = state.toList();
  }

  void updateItem(String name, String id) {
    int foundIndex = state.indexWhere((e) => e.id == id);
    print(foundIndex);
    print(state[foundIndex].name );
    state[foundIndex].name = name;
    state = state.toList();
  }
}
