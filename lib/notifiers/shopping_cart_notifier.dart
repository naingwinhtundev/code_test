import 'package:code_test/data/models/product_model.dart';
import 'package:code_test/data/models/product_model_impl.dart';
import 'package:code_test/data/vos/product_vo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final productModelProvider = Provider<ProductModel>((ref) {
  return ProductModelImpl();
});

final shoppingCartStreamProvider =
    StreamProvider.autoDispose<List<ProductVO>>((ref) {
  final model = ref.watch(productModelProvider);

  return model.getAllProductFromDatabase().map(
        (list) => list.where((p) => (p.isAddedToCart ?? false)).toList(),
      );
});

final totalAmountProvider = Provider.autoDispose<double>((ref) {
  final cartListAsync = ref.watch(shoppingCartStreamProvider);

  return cartListAsync.when(
    data: (shoppingCartProductList) =>
        shoppingCartProductList.fold(0.0, (total, element) {
      return total + ((element.price ?? 0.0) * (element.quantity ?? 1));
    }),
    loading: () => 0.0,
    error: (err, stack) => 0.0,
  );
});

class ShoppingCartActionsNotifier extends Notifier<void> {
  @override
  void build() {}

  void onTapRemoveFromCart(ProductVO? product) {
    if (product?.id == null) return;

    final model = ref.read(productModelProvider);

    final productToSave = product!.copyWith(
      isAddedToCart: false,
      quantity: 0,
    );

    model.saveProduct(product: productToSave);
  }

  void _updateQuantity(ProductVO? product, int change) {
    if (product?.id == null) return;

    final model = ref.read(productModelProvider);
    final currentQuantity = product!.quantity ?? 1;
    final newQuantity = currentQuantity + change;

    if (newQuantity <= 0) {
      onTapRemoveFromCart(product);
      return;
    }

    final productToSave = product.copyWith(
      quantity: newQuantity,
    );

    model.saveProduct(product: productToSave);
  }

  void onTapDecrease({required ProductVO? value}) {
    _updateQuantity(value, -1);
  }

  void onTapIncrease({required ProductVO? value}) {
    _updateQuantity(value, 1);
  }
}

final shoppingCartActionsNotifierProvider =
    NotifierProvider<ShoppingCartActionsNotifier, void>(
  ShoppingCartActionsNotifier.new,
);
