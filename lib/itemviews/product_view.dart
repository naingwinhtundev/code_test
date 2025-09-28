import 'package:code_test/data/vos/product_vo.dart';
import 'package:code_test/utils/share_utils.dart';
import 'package:code_test/values/colors.dart';
import 'package:code_test/values/constants.dart';
import 'package:code_test/values/dimens.dart';
import 'package:code_test/values/strings.dart';
import 'package:code_test/widgets/icon_view.dart';
import 'package:code_test/widgets/product_image_section_view.dart';
import 'package:code_test/widgets/text_button_view.dart';
import 'package:flutter/material.dart';

class ProductView extends StatelessWidget {
  final ProductVO? product;
  final Function(ProductVO?) onTap;
  final Function(ProductVO?) onTapAddToCart;

  const ProductView({
    super.key,
    required this.onTap,
    this.product,
    required this.onTapAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(product),
      child: Container(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        width: double.infinity,
        decoration: BoxDecoration(
          color: colorWhite,
          borderRadius: BorderRadius.circular(radiusCard),
        ),
        margin: EdgeInsets.only(
          bottom: marginMedium,
          right: marginMedium,
          left: marginMedium,
        ),
        child: Column(
          children: [
            ProductImageSectionView(
              height: MediaQuery.sizeOf(context).height * 0.15,
              imageList: product?.images,
            ),
            Container(
              padding: EdgeInsets.all(marginMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: marginMedium,
                children: [
                  Text(
                    product?.name ?? txtEmptyString,
                    overflow: TextOverflow.ellipsis,
                    maxLines: itemViewProductNameMaxLine,
                    style: TextStyle(fontSize: textMedium2),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${product?.price} MMK"),
                      Row(
                        spacing: marginCard,
                        children: [
                          IconView(
                            icon: Icons.share_rounded,
                            color: colorPrimary,
                            onTap: () => onShareLink(context, product),
                          ),
                          TextButtonView(
                            text: txtAddToCart,
                            onTap: () => onTapAddToCart(product),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
