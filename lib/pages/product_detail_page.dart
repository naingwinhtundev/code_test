import 'package:code_test/data/vos/product_vo.dart';
import 'package:code_test/extensions/context_extension.dart';
import 'package:code_test/notifiers/product_detail_notifier.dart';
import 'package:code_test/utils/share_utils.dart';
import 'package:code_test/values/colors.dart';
import 'package:code_test/values/constants.dart';
import 'package:code_test/values/dimens.dart';
import 'package:code_test/values/strings.dart';
import 'package:code_test/widgets/icon_view.dart';
import 'package:code_test/widgets/long_button_view.dart';
import 'package:code_test/widgets/product_image_section_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductDetailPage extends ConsumerWidget {
  final ProductVO? product;

  const ProductDetailPage({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productState = ref.watch(productDetailProvider(product));
    final notifier = ref.read(productDetailProvider(product).notifier);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text(txtProductDetail),
        actions: [
          IconView(
            icon: Icons.favorite,
            color: (productState?.isFavorite ?? false) ? colorRed : colorWhite,
            margin: const EdgeInsets.only(right: marginMedium2),
            onTap: () => notifier.onTapAddToFavorite(),
          ),
        ],
      ),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                ProductImageSectionView(
                  height: MediaQuery.sizeOf(context).height * 0.3,
                  imageList: productState?.images,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: marginMedium2,
                    left: marginMedium2,
                    right: marginMedium2,
                    bottom: marginMedium2 * 2 + longButtonHeight,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: marginMedium,
                    children: [
                      Text(
                        productState?.name ?? txtEmptyString,
                        style: const TextStyle(
                          fontSize: textHeading,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "${productState?.price} MMK",
                        style: const TextStyle(fontSize: textHeading),
                      ),
                      Text(
                        productState?.description ?? txtEmptyString,
                        style: const TextStyle(fontSize: textMedium),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: colorWhite,
            padding: const EdgeInsets.all(marginMedium),
            child: Row(
              spacing: marginMedium2,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: LongButtonView(
                    text: txtShare,
                    isEnable: true,
                    onTap: () {
                      onShareLink(context, productState);
                    },
                    isGhosted: true,
                  ),
                ),
                Expanded(
                  child: LongButtonView(
                    text: txtAddToCart,
                    isEnable: true,
                    onTap: () {
                      notifier.onTapAddToCart();
                      context.showMessageBar(
                          message: "\"${product?.name}\" is added to Cart");
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
