import 'package:equatable/equatable.dart';
import 'package:sign_up_log_in_product_detail/product.dart';

class ProductDetailState extends Equatable {
  final Product? product;
  final int quantity;
  final bool isLiked;

  const ProductDetailState({
    this.product,
    this.quantity = 1,
    this.isLiked = false,
  });

  ProductDetailState copyWith({
    Product? product,
    int? quantity,
    bool? isLiked,
  }) {
    return ProductDetailState(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      isLiked: isLiked ?? this.isLiked,
    );
  }

  @override
  List<Object?> get props => [product, quantity, isLiked];
}
