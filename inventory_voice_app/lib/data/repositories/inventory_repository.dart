import 'package:hive_flutter/hive_flutter.dart';
import '../models/item_model.dart';

class InventoryRepository {
  static const String _boxName = 'inventory';

  Future<Box<ItemModel>> _getBox() async {
    if (!Hive.isBoxOpen(_boxName)) {
      return await Hive.openBox<ItemModel>(_boxName);
    }
    return Hive.box<ItemModel>(_boxName);
  }

  Future<List<ItemModel>> getAllItems() async {
    final box = await _getBox();
    return box.values.toList();
  }

  Future<void> addItem(ItemModel item) async {
    final box = await _getBox();
    await box.put(item.id, item);
  }

  Future<void> deleteItem(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }

  Future<ItemModel?> searchItemByName(String name) async {
    final box = await _getBox();
    try {
      return box.values.firstWhere(
        (item) => item.name.toLowerCase().contains(name.toLowerCase()),
      );
    } catch (e) {
      return null;
    }
  }

  Future<List<ItemModel>> searchItems(String query) async {
    final box = await _getBox();
    return box.values
        .where(
          (item) => item.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }
}
