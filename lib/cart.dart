import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_up_log_in_product_detail/explore_page.dart';
import 'account.dart';
import 'cart_cubit.dart';
import 'cart_state.dart';
import 'foodType_cubit.dart';
import 'foodType_data.dart';
import 'foodType_state.dart';
import 'home_Screen.dart';
import 'item_cubit.dart';
import 'item_data.dart';
import 'item_state.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<StatefulWidget> createState() => _Cart();
}

class _Cart extends State<Cart> {
  FoodType? selectedFoodType;
  bool isShowFoodType = false;
  bool isShowItem = false;

  int _selectedIndex = 2;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => CartCubit()),
          BlocProvider(create: (_) => ItemCubit()),
          BlocProvider(create: (_) => FoodTypeCubit()..loadFoodTypesData()),
        ],
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 50, 0, 0),
                child: Center(
                  child: const Text(
                    "My Cart",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
              ),

              BlocBuilder<FoodTypeCubit, FoodTypeState>(
                builder: (context, state) {
                  if (state is FoodTypeLoadedState) {
                    final FoodTypeCubit foodTypeCubit = context
                        .read<FoodTypeCubit>();
                    final foodTypes = state.foodTypes;
                    return Container(
                      color: Colors.green,
                      margin: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                      padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Food Type',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    (selectedFoodType != null)
                                        ? selectedFoodType!.name
                                        : 'Select food type',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),

                              IconButton(
                                onPressed: foodTypesToggle,
                                icon: isShowFoodType
                                    ? Image.asset(
                                        "assets/images/nutHuongLenTrang.png",
                                        height: 10,
                                      )
                                    : Image.asset(
                                        "assets/images/nutHuongXuongTrang.png",
                                        height: 10,
                                      ),
                              ),
                            ],
                          ),

                          Column(
                            children: [
                              SizedBox(
                                height: isShowFoodType ? 300 : 0,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  padding: EdgeInsets
                                      .zero, // bỏ hết padding mặc định
                                  primary: false,
                                  physics: AlwaysScrollableScrollPhysics(),
                                  itemCount: foodTypes.length,
                                  itemBuilder: (context, index) {
                                    final item = foodTypes[index];
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: 32,
                                              child: Image.asset(
                                                item.imagePath,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                    15,
                                                    0,
                                                    0,
                                                    0,
                                                  ),
                                              child: Text(
                                                item.name,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        ElevatedButton(
                                          onPressed: () {
                                            // 1. Ẩn dropdown FoodType
                                            setState(() {
                                              isShowFoodType = false;
                                              selectedFoodType = item;
                                            });
                                            // 2. load danh sách item theo type vừa chọn
                                            context
                                                .read<ItemCubit>()
                                                .loadItemData(item);
                                          },
                                          child: Text('Select'),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              BlocBuilder<ItemCubit, ItemState>(
                builder: (context, state) {
                  if (state is ItemLoadedState) {
                    final items = state.mockItemsForFoodType;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(15, 10, 15, 5),
                          child: Row(
                            children: [
                              Text(
                                'Detail Information About ',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                state.selectedFoodType.name,
                                style: TextStyle(
                                  fontSize: 17,
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
                          child: Text(state.selectedFoodType.infor),
                        ),
                        Container(
                          width: 250,
                          color: Colors.green,
                          margin: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                          padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Item',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                        ),
                                      ),

                                      Text(
                                        'Select item',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),

                                  IconButton(
                                    onPressed: itemToggle,
                                    icon: isShowItem
                                        ? Image.asset(
                                            "assets/images/nutHuongLenTrang.png",
                                            height: 10,
                                          )
                                        : Image.asset(
                                            "assets/images/nutHuongXuongTrang.png",
                                            height: 10,
                                          ),
                                  ),
                                ],
                              ),

                              SizedBox(
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: isShowItem ? 300 : 0,
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        padding: EdgeInsets
                                            .zero, // bỏ hết padding mặc định
                                        primary: false,
                                        physics:
                                            AlwaysScrollableScrollPhysics(),
                                        itemCount: items.length,
                                        itemBuilder: (context, index) {
                                          final item = items[index];
                                          return InkWell(
                                            onTap: () {
                                              context
                                                  .read<CartCubit>()
                                                  .insertItem(item);
                                            },
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                        5,
                                                        0,
                                                        15,
                                                        0,
                                                      ),
                                                  child: SizedBox(
                                                    height: 37,
                                                    child: Image.asset(
                                                      item.imagePath,
                                                    ),
                                                  ),
                                                ),
                                                Text(
                                                  item.name,
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.white,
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
                            ],
                          ),
                        ),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              //hiển thị danh sách
              BlocBuilder<CartCubit, CartState>(
                builder: (ctx, state) {
                  if (state is CartLoadedState && state.myCarts.isNotEmpty) {
                    // gom nhóm theo foodType
                    final groups = <String, List<Item>>{};
                    for (var it in state.myCarts) {
                      groups.putIfAbsent(it.foodType.name, () => []).add(it);
                    }

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (var entry in groups.entries) ...[
                            Text(
                              entry.key,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            const SizedBox(height: 8),
                            //duyệt từng phần tử con
                            for (var it in entry.value)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      height: 32,
                                      child: Image.asset(it.imagePath),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            it.name,
                                            style: TextStyle(fontSize: 16),
                                          ),
                                          Text(
                                            '\$${it.price.toStringAsFixed(2)}',
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: ImageIcon(
                                        AssetImage("assets/images/dauTru.png"),
                                      ),
                                      onPressed: () =>
                                          ctx.read<CartCubit>().decrement(it),
                                    ),
                                    // Text('${it.count}', style: TextStyle(fontSize: 16)),
                                    Container(
                                      width: 45,
                                      height: 45,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Text(
                                        '${it.count}',
                                        style: TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: ImageIcon(
                                        AssetImage("assets/images/dauCong.png"),
                                      ),
                                      onPressed: () =>
                                          ctx.read<CartCubit>().increment(it),
                                    ),
                                  ],
                                ),
                              ),
                            Divider(color: Colors.green),
                          ],
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: ClipRRect(
        // Bo tròn góc trên của bottom bar
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex, // Chỉ số tab hiện tại
          onTap: _onBottomBarClick, // Hàm xử lý khi nhấn tab
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.green, // Màu khi được chọn
          unselectedItemColor: Colors.black, // Màu khi không được chọn
          backgroundColor: Colors.grey[200], // Màu nền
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

  BottomNavigationBarItem _buildNavItem(String svgPath, String label) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: SvgPicture.asset(
          svgPath,
          height: 24,
          colorFilter: const ColorFilter.mode(
            Colors.black,
            BlendMode.srcIn,
          ), // Màu icon khi không active
        ),
      ),
      activeIcon: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: SvgPicture.asset(
          svgPath,
          height: 24,
          colorFilter: const ColorFilter.mode(
            Colors.green,
            BlendMode.srcIn,
          ), // Màu icon khi active
        ),
      ),
      label: label,
    );
  }

  void _onBottomBarClick(int index) {
    if (index == _selectedIndex) return; // Tránh reload trang hiện tại

    setState(() {
      _selectedIndex = index;
    });

    Widget page;
    switch (index) {
      case 0:
        page = const HomeScreenView();
        break;
      case 1:
        page = const ExplorePage();
        break;
      case 4:
        page = const Account();
        break;
      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation1, animation2) => page,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  void foodTypesToggle() {
    setState(() {
      isShowFoodType = !isShowFoodType;
    });
  }

  void itemToggle() {
    setState(() {
      isShowItem = !isShowItem;
    });
  }
}
