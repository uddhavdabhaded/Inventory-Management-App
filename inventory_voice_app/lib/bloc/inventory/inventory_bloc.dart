import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/inventory_repository.dart';
import 'inventory_event.dart';
import 'inventory_state.dart';

class InventoryBloc extends Bloc<InventoryEvent, InventoryState> {
  final InventoryRepository _repository;

  InventoryBloc({required InventoryRepository repository})
      : _repository = repository,
        super(const InventoryInitial()) {
    on<LoadItems>(_onLoadItems);
    on<AddItem>(_onAddItem);
    on<DeleteItem>(_onDeleteItem);
  }

  Future<void> _onLoadItems(
    LoadItems event,
    Emitter<InventoryState> emit,
  ) async {
    emit(const InventoryLoading());
    try {
      final items = await _repository.getAllItems();
      emit(InventoryLoaded(items));
    } catch (e) {
      emit(InventoryError('Failed to load items: ${e.toString()}'));
    }
  }

  Future<void> _onAddItem(
    AddItem event,
    Emitter<InventoryState> emit,
  ) async {
    try {
      await _repository.addItem(event.item);
      final items = await _repository.getAllItems();
      emit(ItemAdded(items));
    } catch (e) {
      emit(InventoryError('Failed to add item: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteItem(
    DeleteItem event,
    Emitter<InventoryState> emit,
  ) async {
    try {
      await _repository.deleteItem(event.id);
      final items = await _repository.getAllItems();
      emit(InventoryLoaded(items));
    } catch (e) {
      emit(InventoryError('Failed to delete item: ${e.toString()}'));
    }
  }
}
