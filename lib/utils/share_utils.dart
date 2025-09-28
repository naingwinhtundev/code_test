import 'package:code_test/data/vos/product_vo.dart';
import 'package:code_test/extensions/context_extension.dart';
import 'package:code_test/extensions/string_extensions.dart';
import 'package:code_test/values/strings.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

void onShareLink(BuildContext context, ProductVO? product) async {
  final box = context.findRenderObject() as RenderBox?;

  if (product?.link.isNullOrEmpty ?? false || box == null) {
    context.showMessageBar(message: txtEmptyUrlMessage);
    return;
  }

  await SharePlus.instance.share(
    ShareParams(
      uri: Uri.parse(product?.link ?? txtEmptyString),
      subject: product?.name.isNullOrEmpty ?? true ? appName : product?.name,
      title: product?.name.isNullOrEmpty ?? true ? appName : product?.name,
      sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    ),
  );
}
