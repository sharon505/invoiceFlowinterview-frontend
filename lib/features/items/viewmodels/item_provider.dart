import 'package:flutter/material.dart';

import '../models/item_model.dart';
import '../services/item_service.dart';

class ItemProvider extends ChangeNotifier {
  final ItemService _itemService = ItemService();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  List<ItemModel> _items = [];

  List<ItemModel> get items => _items;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // ---------------- GET ITEMS ----------------

  Future<void> getItems() async {
    _setLoading(true);

    _items = await _itemService.getItems();

    _setLoading(false);
  }

  // ---------------- ADD ITEM ----------------

  Future<bool> addItem(ItemModel item) async {
    _setLoading(true);

    final success = await _itemService.addItem(item);

    if (success) {
      await getItems();
    }

    _setLoading(false);

    return success;
  }

  // ---------------- DELETE ITEM ----------------

  Future<bool> deleteItem(int itemId) async {
    _setLoading(true);

    final success = await _itemService.deleteItem(itemId);

    if (success) {
      _items.removeWhere((item) => item.id == itemId);

      notifyListeners();
    }

    _setLoading(false);

    return success;
  }

  // ---------------- REFRESH ----------------

  Future<void> refresh() async {
    await getItems();
  }

  // ---------------- CLEAR ----------------

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
