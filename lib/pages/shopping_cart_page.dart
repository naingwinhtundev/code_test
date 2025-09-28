import 'package:code_test/components/app_list_view.dart';
import 'package:code_test/extensions/context_extension.dart';
import 'package:code_test/itemviews/shopping_cart_view.dart';
import 'package:code_test/notifiers/shopping_cart_notifier.dart';
import 'package:code_test/pages/product_detail_page.dart';
import 'package:code_test/values/dimens.dart';
import 'package:code_test/values/strings.dart';
import 'package:code_test/widgets/empty_view.dart';
import 'package:code_test/widgets/long_button_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShoppingCartPage extends ConsumerWidget {
  const ShoppingCartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartListAsync = ref.watch(shoppingCartStreamProvider);
    final totalAmount = ref.watch(totalAmountProvider);
    final actions = ref.read(shoppingCartActionsNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(txtShoppingCart),
      ),
      body: cartListAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (productList) {
          if (productList.isEmpty) {
            return EmptyView(
              text: txtEmptyShoppingList,
              actionText: txtToProductList,
              onTapAction: () => context.popBack(),
            );
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                AppListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: productList.length,
                  padding: EdgeInsets.only(top: marginCard),
                  itemBuilder: (BuildContext context, int index) {
                    final product = productList[index];
                    return ShoppingCartView(
                      product: product,
                      onTap: (product) => context.pushToNextPage(
                        nextPage: ProductDetailPage(product: product),
                      ),
                      onTapDecrease: (product) =>
                          actions.onTapDecrease(value: product),
                      onTapIncrease: (product) =>
                          actions.onTapIncrease(value: product),
                      onTapRemoveFromCart: (product) {
                        actions.onTapRemoveFromCart(product);
                        context.showMessageBar(
                            message:
                                "\"${product?.name}\" is removed from cart.");
                      },
                    );
                  },
                ),
                Container(
                  padding: EdgeInsets.only(
                    bottom: marginCard,
                    left: marginCard,
                    right: marginCard,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        txtTotalAmount,
                        style: TextStyle(
                          fontSize: textMedium2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "${totalAmount.toStringAsFixed(2)} MMK",
                        style: const TextStyle(
                          fontSize: textMedium,
                        ),
                      )
                    ],
                  ),
                ),
                LongButtonView(
                  text: txtContinueToCheckOut,
                  isEnable: productList.isNotEmpty,
                  onTap: () {},
                  margin: EdgeInsets.only(
                    bottom: marginMedium2,
                    right: marginCard,
                    left: marginCard,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
