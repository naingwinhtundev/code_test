import 'package:code_test/data/vos/product_vo.dart';
import 'package:code_test/values/colors.dart';
import 'package:code_test/values/constants.dart';
import 'package:code_test/values/dimens.dart';
import 'package:code_test/values/strings.dart';
import 'package:code_test/widgets/icon_view.dart';
import 'package:code_test/widgets/image_view.dart';
import 'package:flutter/material.dart';

class ShoppingCartView extends StatelessWidget {
  final ProductVO? product;
  final Function(ProductVO?) onTap;
  final Function(ProductVO?) onTapIncrease;
  final Function(ProductVO?) onTapDecrease;
  final Function(ProductVO?) onTapRemoveFromCart;

  const ShoppingCartView({
    super.key,
    required this.product,
    required this.onTap,
    required this.onTapIncrease,
    required this.onTapDecrease,
    required this.onTapRemoveFromCart,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(product),
      child: Container(
        margin: EdgeInsets.only(
          bottom: marginCard,
          right: marginCard,
          left: marginCard,
        ),
        child: Row(
          spacing: marginMedium,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImageView.network(
              height: shoppingCartImageViewHeight,
              width: shoppingCartImageViewWidth,
              borderRadius: radiusCard,
              imageUrl: product?.images?.first,
            ),
            Expanded(
              child: Column(
                spacing: marginMedium,
                children: [
                  Row(
                    spacing: marginMedium,
                    children: [
                      Expanded(
                        child: Text(
                          product?.name ?? txtEmptyString,
                          maxLines: itemViewProductNameMaxLine,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: textMedium2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      IconView(
                        icon: Icons.remove_shopping_cart_rounded,
                        color: colorRed,
                        onTap: () => onTapRemoveFromCart(product),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(txtQuantity),
                      Row(
                        spacing: marginMedium2,
                        children: [
                          CountControlButtonView(
                            sign: "-",
                            onTap: () => onTapDecrease(product),
                          ),
                          Text(
                            "${product?.quantity}",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          CountControlButtonView(
                            sign: "+",
                            onTap: () => onTapIncrease(product),
                          ),
                        ],
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(txtPrice),
                      Text("${product?.price} MMK"),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(txtAmount),
                      Text(
                          "${(product?.price ?? 0) * (product?.quantity ?? 1)} MMK"),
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

class CountControlButtonView extends StatelessWidget {
  final String sign;
  final Function onTap;

  const CountControlButtonView({
    super.key,
    required this.sign,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Text(
        sign,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: textMedium),
      ),
    );
  }
}
