import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_up_log_in_product_detail/explore_state.dart';
import 'package:sign_up_log_in_product_detail/food.dart';

class ExploreCubit extends Cubit<ExploreState> {
  static final List<Food> _initialCategories = [
    Food(
      name: 'Fresh Fruits\n& Vegetable',
      imageUrl: 'assets/images/Vegetable.png',
      color: Color(0xffE6F8E9),
    ),
    Food(
      name: 'Cooking Oil\n& Ghee',
      imageUrl: 'assets/images/CookingOil.png',
      color: Color(0xffFFF5E8),
    ),
    Food(
      name: 'Meat & Fish',
      imageUrl: 'assets/images/Meat_Fish.png',
      color: Color(0xffFFE9E9),
    ),
    Food(
      name: 'Bakery & Snacks',
      imageUrl: 'assets/images/Bakery.png',
      color: Color(0xffF5E9FF),
    ),
    Food(
      name: 'Dairy & Eggs',
      imageUrl: 'assets/images/Dairy.png',
      color: Color(0xffFFFBE8),
    ),
    Food(
      name: 'Beverages',
      imageUrl: 'assets/images/Beverages.png',
      color: Color(0xffE8F7FF),
    ),
    Food(
      name: 'Beverages',
      imageUrl: 'assets/images/Beverages.png',
      color: Color(0xffE8F7FF),
    ),
    Food(
      name: 'Beverages',
      imageUrl: 'assets/images/Beverages.png',
      color: Color(0xffE8F7FF),
    ),
    Food(
      name: 'Beverages',
      imageUrl: 'assets/images/Beverages.png',
      color: Color(0xffE8F7FF),
    ),
  ];

  ExploreCubit()
    : super(ExploreState(categories: _initialCategories, selectedIndex: 1));

  Future<void> fetchData() async {
    await Future.delayed(const Duration(seconds: 3));
    emit(
      state.copyWith(
        status: ExploreStatus.success,
        categories: _initialCategories,
      ),
    );
  }

  void onTabTapped(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
}
