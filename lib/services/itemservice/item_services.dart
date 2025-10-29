import 'package:flutter/foundation.dart';
import 'package:shopapp/services/database/database_service.dart';

import '../../models/item_model.dart';

class ItemService extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  List<Item> _items = [];

  List<Item> get items => _items;

  Future<void> loadItems() async {
    _items = await _dbService.getItems();
    notifyListeners();
  }

  Future<void> addItem(
    String name,
    double price,
    int quantity,
    String description,
    String imagePath,
  ) async {
    await _dbService.insertItem(
      Item(
        name: name,
        price: price,
        description: description,
        quantity: quantity,
        imagePath: imagePath,
      ),
    );
    await loadItems();
  }

  Future<void> deleteItem(int id) async {
    await _dbService.deleteItem(id);
    await loadItems();
  }

  Future<void> updateItem(Item item) async {
    await _dbService.updateItem(item);
    await loadItems();
  }
}
