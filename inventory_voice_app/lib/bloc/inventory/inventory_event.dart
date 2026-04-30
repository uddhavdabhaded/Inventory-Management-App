import 'package:equatable/equatable.dart';
import '../../data/models/item_model.dart';

abstract class InventoryEvent extends Equatable {
  const InventoryEvent();

  @override
  List<Object?> get props => [];
}

class LoadItems extends InventoryEvent {
  const LoadItems();
}

class AddItem extends InventoryEvent {
  final ItemModel item;
  const AddItem(this.item);

  @override
  List<Object?> get props => [item];
}

class DeleteItem extends InventoryEvent {
  final String id;
  const DeleteItem(this.id);

  @override
  List<Object?> get props => [id];
}
