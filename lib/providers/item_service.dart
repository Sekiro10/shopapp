import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shopapp/models/item_model.dart';
import '../services/itemservice/item_services.dart';

final itemServiceProvider = ChangeNotifierProvider<ItemService>((ref) {
  return ItemService();
});

final itemProvider = Provider<List<Item>>((ref) {
  return ref.watch(itemServiceProvider).items;
});