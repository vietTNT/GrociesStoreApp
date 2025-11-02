import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_up_log_in_product_detail/account.dart';
import 'package:sign_up_log_in_product_detail/cart.dart';

import 'package:sign_up_log_in_product_detail/explore_page.dart';
import 'package:sign_up_log_in_product_detail/home_Screen_Cubit.dart';
import 'package:sign_up_log_in_product_detail/home_Screen_State.dart';
import 'package:sign_up_log_in_product_detail/product.dart';
import 'package:sign_up_log_in_product_detail/food.dart';
import 'package:sign_up_log_in_product_detail/product_detail_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeScreenCubit()..fetchHomeData(),
      child: const HomeScreenView(),
    );
  }
}

class HomeScreenView extends StatefulWidget {
  const HomeScreenView({super.key});

  @override
  State<HomeScreenView> createState() => _HomeScreeniewState();
}

class _HomeScreeniewState extends State<HomeScreenView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeScreenCubit, HomeScreenState>(
      listenWhen: (previous, current) =>
          previous.selectedIndex != current.selectedIndex,
      listener: (context, state) {
        final cubit = context.read<HomeScreenCubit>();
        switch (state.selectedIndex) {
          case 1:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ExplorePage()),
            ).then((_) => cubit.onTabTapped(0));
            break;
          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Cart()),
            ).then((_) => cubit.onTabTapped(0));
            break;
          case 4:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Account()),
            ).then((_) => cubit.onTabTapped(0));
            break;
        }
      },
      child: BlocBuilder<HomeScreenCubit, HomeScreenState>(
        builder: (context, state) {
          switch (state.status) {
            case HomeStatus.loading:
              return const Scaffold(
                backgroundColor: Colors.white,
                body: Center(
                  child: CircularProgressIndicator(color: Colors.black),
                ),
              );
            case HomeStatus.success:
              return buildHomeScreen(context, state);
            case HomeStatus.failure:
              return const Scaffold(
                body: Center(child: Text("Tải dữ liệu thất bại!")),
              );
          }
        },
      ),
    );
  }

  Widget buildHomeScreen(BuildContext context, HomeScreenState state) {
    return Scaffold(
      body: Container(
        color: const Color.fromRGBO(252, 252, 252, 1),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 50, 0, 0),
                  child: SvgPicture.asset(
                    'assets/images/logo.svg',
                    width: 50,
                    height: 40,
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SvgPicture.asset('assets/images/location.svg'),
                      const SizedBox(width: 10),
                      Text(
                        'Dhaka, Banassre',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[800],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                  ),
                  child: TextField(
                    style: const TextStyle(fontSize: 18, color: Colors.black),
                    controller: _searchController,
                    decoration: InputDecoration(
                      labelText: "Search Store",
                      labelStyle: const TextStyle(
                        color: Color.fromARGB(255, 71, 63, 63),
                        fontSize: 18,
                      ),
                      prefixIcon: Transform.scale(
                        scale: 0.5,
                        child: SvgPicture.asset('assets/images/Search.svg'),
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Image.asset('assets/images/banner.png'),
              ),

              _buildProductSection(
                title: 'Exclusive Offer',
                products: state.data!.Products,
              ),
              _buildProductSection(
                title: 'Best Selling',
                products: state.data!.bestSelling,
              ),
              _buildGroceriesSection(
                title: 'Groceries',
                foods: state.data!.food,
              ),
              _buildProductSection(
                title: 'Fresh Food',
                products: state.data!.freshfood,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomNavigationBar(
          currentIndex: state.selectedIndex,
          onTap: (index) => context.read<HomeScreenCubit>().onTabTapped(index),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.black,
          backgroundColor: Colors.grey[200],
          elevation: 20,
          items: <BottomNavigationBarItem>[
            _buildNavItem('assets/images/Shop.svg', 'Shop'),
            _buildNavItem('assets/images/Explore.svg', 'Explore'),
            _buildNavItem('assets/images/Cart.svg', 'Cart'),
            _buildNavItem('assets/images/Favourite.svg', 'Favourite'),
            _buildNavItem('assets/images/Account.svg', 'Account'),
          ],
        ),
      ),
    );
  }

  Widget _buildProductSection({
    required String title,
    required List<Product> products,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              const Text('See all', style: TextStyle(color: Colors.green)),
            ],
          ),
        ),
        SizedBox(
          height: 230,
          child: ListView.builder(
            padding: const EdgeInsets.only(left: 20),
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return _buildProductCard(product);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(Product product) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(product: product),
          ),
        );
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 12),
        child: Card(
          color: Colors.white,
          elevation: 2.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  height: 100,
                  child: Center(
                    child: product.imageUrl.isNotEmpty
                        ? Image.asset(product.imageUrl, fit: BoxFit.contain)
                        : Icon(
                            Icons.image_not_supported,
                            size: 40,
                            color: Colors.grey[400],
                          ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  product.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  product.subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      product.price,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGroceriesSection({
    required String title,
    required List<Food> foods,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              const Text('See all', style: TextStyle(color: Colors.green)),
            ],
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            padding: const EdgeInsets.only(left: 20),
            scrollDirection: Axis.horizontal,
            itemCount: foods.length,
            itemBuilder: (context, index) {
              final foodItem = foods[index];
              return _buildFoodCard(foodItem);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFoodCard(Food food) {
    return Container(
      width: 250,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        color: food.color,
        elevation: 2.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                height: 100,
                child: Center(
                  child: food.imageUrl.isNotEmpty
                      ? Image.asset(food.imageUrl, fit: BoxFit.contain)
                      : Icon(
                          Icons.image_not_supported,
                          size: 40,
                          color: Colors.grey[400],
                        ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                food.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(String svgPath, String label) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: SvgPicture.asset(
          svgPath,
          height: 24,
          colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
        ),
      ),
      activeIcon: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: SvgPicture.asset(
          svgPath,
          height: 24,
          colorFilter: const ColorFilter.mode(Colors.green, BlendMode.srcIn),
        ),
      ),
      label: label,
    );
  }
}
