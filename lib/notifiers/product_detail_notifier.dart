import 'dart:async';

import 'package:code_test/data/models/product_model.dart';
import 'package:code_test/data/models/product_model_impl.dart';
import 'package:code_test/data/vos/product_vo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductDetailNotifier extends StateNotifier<ProductVO?> {
  final ProductModel _productModel = ProductModelImpl();
  StreamSubscription<ProductVO?>? _subscription;

  ProductDetailNotifier(ProductVO? initial) : super(initial) {
    if (initial != null) {
      _subscription = _productModel
          .getProductByIdFromDatabase(productId: initial.id)
          .listen((event) {
        /// The stream provides a new immutable object, so this is safe.
        state = event ?? initial;
      });
    }
  }

  void onTapAddToCart() {
    if (state == null) return;

    _productModel.saveProduct(
        product: state = state?.copyWith(
      isAddedToCart: true,
      quantity: 1,
    ));
  }

  void onTapAddToFavorite() {
    if (state == null) return;

    _productModel.saveProduct(
      product: state = state?.copyWith(
        isFavorite: !(state?.isFavorite ?? false),
      ),
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

/// Provider to be used in the UI
final productDetailProvider =
    StateNotifierProvider.family<ProductDetailNotifier, ProductVO?, ProductVO?>(
  (ref, product) => ProductDetailNotifier(
    product,
  ),
);
