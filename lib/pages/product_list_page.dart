import 'package:code_test/components/app_list_view.dart';
import 'package:code_test/extensions/context_extension.dart';
import 'package:code_test/extensions/string_extensions.dart';
import 'package:code_test/itemviews/product_view.dart';
import 'package:code_test/notifiers/product_list_notifier.dart';
import 'package:code_test/pages/product_detail_page.dart';
import 'package:code_test/pages/shopping_cart_page.dart';
import 'package:code_test/values/constants.dart';
import 'package:code_test/values/dimens.dart';
import 'package:code_test/values/strings.dart';
import 'package:code_test/widgets/empty_view.dart';
import 'package:code_test/widgets/icon_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductListPage extends ConsumerWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(productListControllerProvider);
    final actionsNotifier =
        ref.read(productListActionsNotifierProvider.notifier);
    final searchText = ref.watch(searchTextProvider);
    final filteredListAsyncValue = ref.watch(filteredProductListProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(appName),
        actions: [
          IconView(
            icon: Icons.shopping_cart_outlined,
            margin: EdgeInsets.only(
              right: marginMedium2,
            ),
            onTap: () => context.pushToNextPage(
              nextPage: const ShoppingCartPage(),
            ),
          ),
        ],
      ),
      body: filteredListAsyncValue.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (productList) => Stack(
          children: [
            productList.isEmpty
                ? EmptyView(
                    text: searchText.isNotNullOrEmpty
                        ? "\"$searchText\" not found.\nTry Another Word."
                        : "There is No Products",
                  )
                : AppListView(
                    itemCount: productList.length,
                    padding: EdgeInsets.only(
                        top: (marginMedium2 * 2) + kToolbarHeight),
                    itemBuilder: (BuildContext context, int index) {
                      final product = productList[index];
                      return ProductView(
                        onTapAddToCart: (product) {
                          actionsNotifier.onTapAddToCart(product: product);
                          context.showMessageBar(
                              message: "\"${product?.name}\" is added to Cart");
                        },
                        product: product,
                        onTap: (product) => context.pushToNextPage(
                          nextPage: ProductDetailPage(
                            product: product,
                          ),
                        ),
                      );
                    },
                  ),
            Container(
              margin: EdgeInsets.all(marginMedium2),
              child: TextField(
                controller: controller.searchController,
                maxLines: searchTextFieldMaxLine,
                decoration: InputDecoration(
                  hintText: 'Search for products',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: searchText.isNotNullOrEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () => controller.onClearSearchText(),
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(radiusLarge),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade200,
                ),
                onSubmitted: (value) {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
