import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:sign_up_log_in_product_detail/product.dart';
import 'package:sign_up_log_in_product_detail/product_detail_cubit.dart';
import 'package:sign_up_log_in_product_detail/product_detail_state.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductDetailCubit(product: product),
      child: const ProductDetailView(),
    );
  }
}

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocBuilder<ProductDetailCubit, ProductDetailState>(
      builder: (context, state) {
        if (state.product == null) {
          return const Scaffold(
            body: Center(child: Text('Sản phẩm không tồn tại')),
          );
        }

        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: double.infinity,
                  height: screenHeight / 2.6,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(30),
                    ),
                    color: Color.fromRGBO(242, 243, 242, 1),
                  ),
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 40, 10, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            IconButton(
                              icon: SvgPicture.asset('assets/images/back.svg'),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                            IconButton(
                              icon: SvgPicture.asset('assets/images/up.svg'),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Stack(
                          children: <Widget>[
                            Center(
                              child: Image.asset(
                                state.product!.imageUrl,
                                fit: BoxFit.contain,
                                width: screenHeight / 3.3,
                                height: screenHeight / 3.3,
                              ),
                            ),
                            Center(
                              child: SvgPicture.asset(
                                'assets/images/chuyentiep.svg',
                                width: screenHeight / 3.6,
                                height: screenHeight / 3.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              state.product!.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),

                          IconButton(
                            icon: SvgPicture.asset(
                              'assets/images/tym.svg',
                              colorFilter: ColorFilter.mode(
                                state.isLiked ? Colors.red : Colors.grey,
                                BlendMode.srcIn,
                              ),
                            ),
                            onPressed: () =>
                                context.read<ProductDetailCubit>().toggleLike(),
                          ),
                        ],
                      ),

                      Text(
                        state.product!.subtitle,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 30.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                IconButton(
                                  icon: SvgPicture.asset(
                                    'assets/images/dec.svg',
                                  ),
                                  onPressed: () => context
                                      .read<ProductDetailCubit>()
                                      .decrementQuantity(),
                                ),
                                const SizedBox(width: 5),
                                Container(
                                  width: 45,
                                  height: 45,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16.0),
                                    border: Border.all(
                                      color: Colors.grey.shade300,
                                      width: 1.5,
                                    ),
                                  ),

                                  child: Text(
                                    "${state.quantity}",
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                IconButton(
                                  icon: SvgPicture.asset(
                                    'assets/images/inc.svg',
                                  ),
                                  onPressed: () => context
                                      .read<ProductDetailCubit>()
                                      .incrementQuantity(),
                                ),
                              ],
                            ),

                            Text(
                              state.product!.price,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      _buildDetailRow(
                        title: "Product Detail",
                        isExpanded: true,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.0),
                        child: Text(
                          "Apples Are Nutritious. Apples May Be Good For Weight Loss. Apples May Be Good For Your Heart. As Part Of A Healtful And Varied Diet.",
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Divider(height: 1),
                      _buildDetailRow(title: "Nutritions", hasBadge: true),
                      const Divider(height: 1),
                      _buildDetailRow(title: "Review", hasRating: true),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 65,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF53B175),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(19),
                            ),
                          ),
                          onPressed: () => null,
                          child: const Text(
                            "Add To Basket",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow({
    required String title,
    bool isExpanded = false,
    bool hasBadge = false,
    bool hasRating = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            title,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              if (hasBadge)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text("100gr", style: TextStyle(fontSize: 10)),
                ),
              if (hasRating)
                Row(
                  children: List.generate(
                    5,
                    (index) => const Icon(
                      Icons.star,
                      color: Color(0xFFF3603F),
                      size: 18,
                    ),
                  ),
                ),
              const SizedBox(width: 15),
              SvgPicture.asset(
                isExpanded
                    ? 'assets/images/mota.svg'
                    : 'assets/images/morong.svg',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
