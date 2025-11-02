import 'foodType_data.dart';
import 'item_data.dart';

abstract class ItemState {}

class ItemInitialState extends ItemState {}

class ItemLoadingState extends ItemState {}

class ItemLoadedState extends ItemState {
  List<Item> mockItemsForFoodType;
  FoodType selectedFoodType;

  ItemLoadedState({
    required this.mockItemsForFoodType,
    required this.selectedFoodType,
  });

  ItemLoadedState copyWith({
    List<Item>? mockItemsForFoodType,
    // FoodType? selectedFoodType,
  }) {
    return ItemLoadedState(
      mockItemsForFoodType: mockItemsForFoodType ?? this.mockItemsForFoodType,
      selectedFoodType: selectedFoodType ?? this.selectedFoodType,
    );
  }
}

class ItemErrorState extends ItemState {}
