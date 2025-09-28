import 'package:code_test/extensions/string_extensions.dart';
import 'package:code_test/values/colors.dart';
import 'package:code_test/values/dimens.dart';
import 'package:code_test/values/strings.dart';
import 'package:flutter/material.dart';

class EmptyView extends StatelessWidget {
  final bool visibility;
  final double? width;
  final double? height;
  final String text;
  final String? actionText;
  final Function? onTapAction;

  const EmptyView({
    super.key,
    this.visibility = true,
    this.width,
    this.height,
    required this.text,
    this.actionText,
    this.onTapAction,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visibility,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: marginMedium2,
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: textMedium,
                fontWeight: FontWeight.bold,
              ),
            ),
            Visibility(
              visible: actionText.isNotNullOrEmpty,
              child: GestureDetector(
                onTap: () => onTapAction?.call(),
                child: Text(
                  actionText ?? txtEmptyString,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: textMedium,
                    decoration: TextDecoration.underline,
                    decorationColor: colorPrimary,
                    color: colorPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
