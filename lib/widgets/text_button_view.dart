import 'package:code_test/values/colors.dart';
import 'package:code_test/values/dimens.dart';
import 'package:flutter/material.dart';

class TextButtonView extends StatelessWidget {
  final String text;
  final Function onTap;
  final EdgeInsets? margin;

  const TextButtonView({
    super.key,
    required this.text,
    required this.onTap,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap.call(),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: marginCard,
          vertical: marginSmallMedium,
        ),
        decoration: BoxDecoration(
          color: colorPrimary,
          borderRadius: BorderRadius.circular(radiusExtraLarge),
        ),
        child: Text(
          text,
          style: TextStyle(color: colorWhite),
        ),
      ),
    );
  }
}
