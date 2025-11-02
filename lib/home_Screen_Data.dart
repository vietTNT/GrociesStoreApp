import 'package:flutter/material.dart';
import 'food.dart';
import 'product.dart';

class HomeScreenData {
  final List<Product> Products;
  final List<Product> bestSelling;
  final List<Product> freshfood;
  final List<Food> food;
  HomeScreenData({
    required this.Products,
    required this.bestSelling,
    required this.freshfood,
    required this.food,
  });
}
