import 'package:code_test/data/models/product_model.dart';
import 'package:code_test/data/models/product_model_impl.dart';
import 'package:code_test/data/vos/product_vo.dart';
import 'package:code_test/values/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final productModelProvider =
    Provider<ProductModel>((ref) => ProductModelImpl());
final searchTextProvider = StateProvider<String?>((ref) => null);

final productListStreamProvider =
    StreamProvider.autoDispose<List<ProductVO>>((ref) {
  final ProductModel model = ref.watch(productModelProvider);

  List<ProductVO> combinedList = [...demoProductList];

  return model.getAllProductFromDatabase().map((dbProducts) {
    for (var dbProduct in dbProducts) {
      int index = combinedList.indexWhere((p) => p.id == dbProduct.id);
      if (index != -1) {
        combinedList[index] = combinedList[index].copyWith(
          isAddedToCart: dbProduct.isAddedToCart,
          isFavorite: dbProduct.isFavorite,
          quantity: dbProduct.quantity,
        );
      }
    }
    return combinedList;
  });
});

final filteredProductListProvider =
    Provider.autoDispose<AsyncValue<List<ProductVO>>>((ref) {
  final productListAsync = ref.watch(productListStreamProvider);
  final searchText = ref.watch(searchTextProvider);
  final lowerCaseSearchText = searchText?.toLowerCase().trim();

  return productListAsync.when(
    loading: () => const AsyncValue.loading(),
    error: (err, stack) => AsyncValue.error(err, stack),
    data: (products) {
      if (lowerCaseSearchText == null || lowerCaseSearchText.isEmpty) {
        return AsyncValue.data(products);
      }

      final filtered = products.where((element) {
        if (element.name == null || element.name!.isEmpty) {
          return false;
        }
        return element.name!.toLowerCase().contains(lowerCaseSearchText);
      }).toList();

      return AsyncValue.data(filtered);
    },
  );
});

class ProductListActionsNotifier extends Notifier<void> {
  @override
  void build() {}

  void onTapAddToCart({required ProductVO? product}) {
    final ProductModel model = ref.read(productModelProvider);

    final productToSave = product?.copyWith(
      isAddedToCart: true,
      quantity: 1,
    );

    model.saveProduct(product: productToSave);
  }
}

final productListActionsNotifierProvider =
    NotifierProvider<ProductListActionsNotifier, void>(
  ProductListActionsNotifier.new,
);

typedef ProductListRef = AutoDisposeProviderRef<ProductListController>;

class ProductListController {
  final TextEditingController searchController;
  final ProductListRef
      ref;

  ProductListController(this.ref) : searchController = TextEditingController() {
    searchController.addListener(_onControllerChange);
  }

  void _onControllerChange() {
    ref.read(searchTextProvider.notifier).state = searchController.text;
  }

  void onClearSearchText() {
    searchController.clear();
    ref.read(searchTextProvider.notifier).state = null;
  }

  void dispose() {
    searchController.removeListener(_onControllerChange);
    searchController.dispose();
  }
}

final productListControllerProvider =
    Provider.autoDispose<ProductListController>((ref) {
  final controller = ProductListController(ref);
  ref.onDispose(() => controller.dispose());
  return controller;
});
