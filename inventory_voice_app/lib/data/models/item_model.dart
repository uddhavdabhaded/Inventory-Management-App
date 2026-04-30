// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

import 'package:hive/hive.dart';
import 'item_model.dart';

part 'item_model.g.dart';

@HiveType(typeId: 0)
class ItemModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final int quantity;

  @HiveField(3)
  final double salePrice;

  ItemModel({
    required this.id,
    required this.name,
    required this.quantity,
    required this.salePrice,
  });

  ItemModel copyWith({
    String? id,
    String? name,
    int? quantity,
    double? salePrice,
  }) {
    return ItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      salePrice: salePrice ?? this.salePrice,
    );
  }

  @override
  String toString() =>
      'ItemModel(id: $id, name: $name, quantity: $quantity, salePrice: $salePrice)';
}
