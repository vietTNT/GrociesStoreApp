import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_up_log_in_product_detail/product.dart';
import 'product_detail_state.dart';

class ProductDetailCubit extends Cubit<ProductDetailState> {
  ProductDetailCubit({required Product product})
    : super(ProductDetailState(product: product, quantity: 1, isLiked: false));

  void incrementQuantity() {
    emit(state.copyWith(quantity: state.quantity + 1));
  }

  void decrementQuantity() {
    if (state.quantity > 1) {
      emit(state.copyWith(quantity: state.quantity - 1));
    }
  }

  void toggleLike() {
    emit(state.copyWith(isLiked: !state.isLiked));
  }
}
