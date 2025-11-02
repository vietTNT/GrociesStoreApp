import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_up_log_in_product_detail/food.dart';
import 'package:sign_up_log_in_product_detail/home_Screen_Data.dart';
import 'package:sign_up_log_in_product_detail/home_Screen_State.dart';
import 'package:sign_up_log_in_product_detail/product.dart';
import 'cart.dart';

class HomeScreenCubit extends Cubit<HomeScreenState> {
  HomeScreenCubit() : super(const HomeScreenState());

  Future<void> fetchHomeData() async {
    try {
      await Future.delayed(const Duration(seconds: 3));

      final List<Product> products = [
        Product(
          name: "Organic Bananas",
          subtitle: "7pcs, Priceg",
          price: "\$4.99",
          imageUrl: "assets/images/banana.png",
        ),
        Product(
          name: "Red Apple",
          subtitle: "1kg, Priceg",
          price: "\$4.99",
          imageUrl: "assets/images/apple.png",
        ),
        Product(
          name: "Green Grapes",
          subtitle: "500g, Priceg",
          price: "\$3.49",
          imageUrl: "",
        ),
        Product(
          name: "Orange",
          subtitle: "1kg, Priceg",
          price: "\$2.99",
          imageUrl: "",
        ),
        Product(
          name: "Broccoli",
          subtitle: "500g, Priceg",
          price: "\$2.79",
          imageUrl: "",
        ),
        Product(
          name: "Carrots",
          subtitle: "1kg, Priceg",
          price: "\$1.99",
          imageUrl: "",
        ),
      ];
      final List<Product> bestSelling = [
        Product(
          name: "Bell Pepper Red",
          subtitle: "1kg, Priceg",
          price: "\$4.99",
          imageUrl: "assets/images/Pepper.png",
        ),
        Product(
          name: "Ginger",
          subtitle: "250gm, Priceg",
          price: "\$4.99",
          imageUrl: "assets/images/Ginger.png",
        ),
        Product(
          name: "Green Grapes",
          subtitle: "500g, Priceg",
          price: "\$3.49",
          imageUrl: "",
        ),
        Product(
          name: "Orange",
          subtitle: "1kg, Priceg",
          price: "\$2.99",
          imageUrl: "",
        ),
        Product(
          name: "Broccoli",
          subtitle: "500g, Priceg",
          price: "\$2.79",
          imageUrl: "",
        ),
        Product(
          name: "Carrots",
          subtitle: "1kg, Priceg",
          price: "\$1.99",
          imageUrl: "",
        ),
      ];
      final List<Product> freshfood = [
        Product(
          name: "Beef Bone",
          subtitle: "1kg, Priceg",
          price: "\$4.99",
          imageUrl: "assets/images/Beef.png",
        ),
        Product(
          name: "Broiler Chicken",
          subtitle: "1kg, Priceg",
          price: "\$4.99",
          imageUrl: "assets/images/chicken.png",
        ),
        Product(
          name: "Green Grapes",
          subtitle: "500g, Priceg",
          price: "\$3.49",
          imageUrl: "",
        ),
        Product(
          name: "Orange",
          subtitle: "1kg, Priceg",
          price: "\$2.99",
          imageUrl: "",
        ),
        Product(
          name: "Broccoli",
          subtitle: "500g, Priceg",
          price: "\$2.79",
          imageUrl: "",
        ),
        Product(
          name: "Carrots",
          subtitle: "1kg, Priceg",
          price: "\$1.99",
          imageUrl: "",
        ),
      ];
      final List<Food> food = [
        Food(
          name: "Pulses",
          color: Color(0xFFF8A44C),
          imageUrl: "assets/images/Pulses.png",
        ),
        Food(
          name: "Rice",
          color: Color(0xFF53B175),
          imageUrl: "assets/images/Rice.png",
        ),
        Food(name: "Green Grapes", color: Color(0xFF4), imageUrl: ""),
      ];

      final homeScreenData = HomeScreenData(
        Products: products,
        bestSelling: bestSelling,
        freshfood: freshfood,
        food: food,
      );

      if (!isClosed) {
        emit(state.copyWith(status: HomeStatus.success, data: homeScreenData));
      }
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(status: HomeStatus.failure));
      }
    }
  }

  void onTabTapped(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
}
