import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_up_log_in_product_detail/account/cubit/account_cubit.dart';
import 'package:sign_up_log_in_product_detail/account/cubit/account_state.dart';
import 'package:sign_up_log_in_product_detail/cart.dart';
import 'package:sign_up_log_in_product_detail/explore_page.dart';
import 'package:sign_up_log_in_product_detail/home_Screen.dart';
import 'package:sign_up_log_in_product_detail/login_page.dart';

class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountCubit()..fetchAccount(),
      child: const _Account(),
    );
  }
}

class _Account extends StatelessWidget {
  const _Account({super.key});

  final List<Map<String, String>> menuItems = const [
    {'imagePath': 'assets/images/Orders.png', 'title': 'Orders'},
    {'imagePath': 'assets/images/MyDetails.png', 'title': 'My Details'},
    {
      'imagePath': 'assets/images/Deliceryaddress.png',
      'title': 'Delivery Address',
    },
    {'imagePath': 'assets/images/Payment.png', 'title': 'Payment Methods'},
    {'imagePath': 'assets/images/PromoCord.png', 'title': 'Promo Cord'},
    {'imagePath': 'assets/images/Notifecation.png', 'title': 'Notifications'},
    {'imagePath': 'assets/images/help.png', 'title': 'Help'},
    {'imagePath': 'assets/images/about.png', 'title': 'About'},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountCubit, AccountState>(
      listener: (context, state) {
        // Thông báo lỗi nếu có
        if (state.generalError.isNotEmpty) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                backgroundColor: Colors.redAccent,
                content: Text(state.generalError),
              ),
            );
        }

        //  Xử lý logout
        if (state.logoutStatus == LogoutStatus.showConfirmation) {
          _showLogoutDialog(context);
        } else if (state.logoutStatus == LogoutStatus.loggedOut) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginPage()),
            (Route<dynamic> route) => false,
          );
        }

        //  Chuyển tab
        switch (state.selectedIndex) {
          case 0:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
            break;
          case 1:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExplorePage()),
            );
            break;
          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Cart()),
            );
            break;
        }
      },
      builder: (context, state) {
        if (state.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator(color: Colors.green)),
          );
        }

        if (!state.isAccessActive) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lock_outline, size: 70, color: Colors.grey),
                  const SizedBox(height: 10),
                  const Text(
                    "Bạn chưa đăng nhập",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      child: Text(
                        "Đăng nhập ngay",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // Hiển thị khi có dữ liệu tài khoản
        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 40, 20, 0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: state.avatarPath.startsWith('http')
                            ? NetworkImage(state.avatarPath)
                            : AssetImage(
                                    state.avatarPath.isNotEmpty
                                        ? state.avatarPath
                                        : 'assets/images/avatar.png',
                                  )
                                  as ImageProvider,
                      ),

                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    state.userName,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SvgPicture.asset(
                                  'assets/images/pen.svg',
                                  width: 16,
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              state.userEmail,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: menuItems.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Image.asset(
                        menuItems[index]['imagePath']!,
                        width: 26,
                        height: 26,
                      ),
                      title: Text(
                        menuItems[index]['title']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.black,
                      ),
                      onTap: () {},
                    );
                  },
                  separatorBuilder: (context, index) => const Divider(
                    indent: 20,
                    endIndent: 20,
                    thickness: 1,
                    color: Color(0xFFE2E2E2),
                  ),
                ),
                //  Nút Delete All Scans
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                  child: SizedBox(
                    width: 150,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(19),
                        ),
                      ),
                      onPressed: () async {
                        final cubit = context.read<AccountCubit>();
                        await cubit.deleteAllScan();

                        final message = cubit.state.generalError;
                        if (message == 'DELETE_SUCCESS') {
                          _showDialog(
                            context,
                            "Delete Successful",
                            "All scans have been deleted successfully.",
                            Colors.green,
                          );
                        } else {
                          _showDialog(
                            context,
                            "Delete Failed",
                            "Could not delete scans. Please try again.",
                            Colors.red,
                          );
                        }
                      },
                      child: const Text(
                        "Delete",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
                  child: SizedBox(
                    width: double.infinity,
                    height: 65,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(19),
                        ),
                      ),
                      onPressed: () =>
                          context.read<AccountCubit>().logoutRequested(),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 20.0),
                            child: Icon(Icons.logout, color: Colors.green),
                          ),
                          Text(
                            "Log Out",
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          //  Bottom Navigation
          bottomNavigationBar: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: BottomNavigationBar(
              currentIndex: state.selectedIndex,
              onTap: (index) => context.read<AccountCubit>().onTabTapped(index),
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.green,
              unselectedItemColor: Colors.black,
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
        padding: const EdgeInsets.only(top: 8.0, bottom: 4.0),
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

  void _showDialog(
    BuildContext context,
    String title,
    String message,
    Color color,
  ) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          title,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final cubit = context.read<AccountCubit>();
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Log Out'),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              child: const Text('No', style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              child: const Text('Yes', style: TextStyle(color: Colors.green)),
              onPressed: () {
                Navigator.of(dialogContext).pop();
                cubit.confirmLogout();
              },
            ),
          ],
        );
      },
    ).then((_) => cubit.resetLogoutStatus());
  }
}
