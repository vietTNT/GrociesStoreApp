import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_up_log_in_product_detail/account.dart';
import 'package:sign_up_log_in_product_detail/cart.dart';
import 'package:sign_up_log_in_product_detail/explore_cubit.dart';
import 'package:sign_up_log_in_product_detail/explore_state.dart';

import 'package:sign_up_log_in_product_detail/home_Screen.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExploreCubit()..fetchData(),
      child: const ExploreView(),
    );
  }
}

class ExploreView extends StatefulWidget {
  const ExploreView({super.key});

  @override
  State<ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<ExploreView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ExploreCubit, ExploreState>(
      listenWhen: (previous, current) =>
          previous.selectedIndex != current.selectedIndex,
      listener: (context, state) {
        // Logic điều hướng khi tab thay đổi
        switch (state.selectedIndex) {
          case 0:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
            break;
          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Cart()),
            );
            break;
          case 4:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Account()),
            );
            break;
        }
      },
      child: BlocBuilder<ExploreCubit, ExploreState>(
        builder: (context, state) {
          return Scaffold(
            body: Stack(
              children: [
                Container(
                  color: const Color.fromRGBO(252, 252, 252, 1),
                  child: SingleChildScrollView(
                    child: Column(
                      children: <Widget>[
                        const Padding(
                          padding: EdgeInsets.fromLTRB(0, 50, 0, 20),
                          child: Center(
                            child: Text(
                              'Find Products',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: const BorderRadius.all(
                                Radius.circular(20),
                              ),
                            ),
                            child: TextField(
                              style: const TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                              ),
                              controller: _searchController,
                              decoration: InputDecoration(
                                labelText: "Search Store",
                                labelStyle: const TextStyle(
                                  color: Color.fromARGB(255, 71, 63, 63),
                                  fontSize: 18,
                                ),
                                prefixIcon: Transform.scale(
                                  scale: 0.5,
                                  child: SvgPicture.asset(
                                    'assets/images/Search.svg',
                                  ),
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                          child: GridView.builder(
                            itemCount: state.categories.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 15.0,
                                  mainAxisSpacing: 15.0,
                                  childAspectRatio: 0.9,
                                ),
                            itemBuilder: (BuildContext context, int index) {
                              final productItems = state.categories[index];
                              return Container(
                                decoration: BoxDecoration(
                                  color: productItems.color,
                                  borderRadius: BorderRadius.circular(18.0),
                                  border: Border.all(
                                    color: productItems.color,
                                    width: 1.0,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      productItems.imageUrl,
                                      height: 80,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(height: 20),
                                    Text(
                                      productItems.name,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                if (state.status == ExploreStatus.loading)
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withOpacity(0.7),
                      child: const Center(
                        child: CircularProgressIndicator(color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
            bottomNavigationBar: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: BottomNavigationBar(
                currentIndex: state.selectedIndex,
                onTap: (index) =>
                    context.read<ExploreCubit>().onTabTapped(index),
                type: BottomNavigationBarType.fixed,
                selectedItemColor: Colors.green,
                unselectedItemColor: Colors.black,
                backgroundColor: Colors.grey[200],
                elevation: 20,
                items: <BottomNavigationBarItem>[
                  _buildNavItem(
                    'assets/images/Shop.svg',
                    'Shop',
                    0,
                    state.selectedIndex,
                  ),
                  _buildNavItem(
                    'assets/images/Explore.svg',
                    'Explore',
                    1,
                    state.selectedIndex,
                  ),
                  _buildNavItem(
                    'assets/images/Cart.svg',
                    'Cart',
                    2,
                    state.selectedIndex,
                  ),
                  _buildNavItem(
                    'assets/images/Favourite.svg',
                    'Favourite',
                    3,
                    state.selectedIndex,
                  ),
                  _buildNavItem(
                    'assets/images/Account.svg',
                    'Account',
                    4,
                    state.selectedIndex,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
    String svgPath,
    String label,
    int index,
    int currentIndex,
  ) {
    final bool isSelected = index == currentIndex;
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: SvgPicture.asset(
          svgPath,
          height: 24,
          colorFilter: ColorFilter.mode(
            isSelected ? Colors.green : Colors.black,
            BlendMode.srcIn,
          ),
        ),
      ),
      label: label,
    );
  }
}
