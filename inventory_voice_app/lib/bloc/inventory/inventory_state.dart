import 'package:equatable/equatable.dart';
import '../../data/models/item_model.dart';

abstract class InventoryState extends Equatable {
  const InventoryState();

  @override
  List<Object?> get props => [];
}

class InventoryInitial extends InventoryState {
  const InventoryInitial();
}

class InventoryLoading extends InventoryState {
  const InventoryLoading();
}

class InventoryLoaded extends InventoryState {
  final List<ItemModel> items;
  const InventoryLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class InventoryError extends InventoryState {
  final String message;
  const InventoryError(this.message);

  @override
  List<Object?> get props => [message];
}

class ItemAdded extends InventoryState {
  final List<ItemModel> items;
  const ItemAdded(this.items);

  @override
  List<Object?> get props => [items];
}
