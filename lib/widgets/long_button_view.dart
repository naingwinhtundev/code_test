import 'package:code_test/values/colors.dart';
import 'package:code_test/values/constants.dart';
import 'package:code_test/values/dimens.dart';
import 'package:flutter/material.dart';

class LongButtonView extends StatelessWidget {
  final String text;
  final bool isEnable;
  final bool isGhosted;
  final EdgeInsetsGeometry? margin;
  final Function onTap;

  const LongButtonView({
    super.key,
    required this.text,
    required this.isEnable,
    this.isGhosted = false,
    this.margin,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => isEnable ? onTap() : null,
      child: Container(
        width: MediaQuery.sizeOf(context).width,
        height: longButtonHeight,
        margin: margin,
        padding: EdgeInsets.all(marginCard),
        decoration: BoxDecoration(
          color: isGhosted
              ? colorTransparent
              : isEnable
                  ? colorPrimary
                  : colorWhite,
          borderRadius: BorderRadius.circular(radiusMedium),
          border: isGhosted ? Border.all() : null,
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: textMedium,
            fontWeight: FontWeight.bold,
            color: isGhosted
                ? colorBlack
                : isEnable
                    ? colorWhite
                    : colorBlack,
          ),
        ),
      ),
    );
  }
}
