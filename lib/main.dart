import 'package:code_test/data/vos/product_vo.dart';
import 'package:code_test/pages/product_list_page.dart';
import 'package:code_test/values/colors.dart';
import 'package:code_test/values/dimens.dart';
import 'package:code_test/values/hive_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  await Hive.initFlutter();

  Hive.registerAdapter(ProductVOAdapter());

  await Hive.openBox<ProductVO>(boxNameProductVO);

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Code Test',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: colorPrimary),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          iconTheme: IconThemeData(color: colorWhite),
          backgroundColor: colorPrimary,
          titleTextStyle: TextStyle(
            color: colorWhite,
            fontSize: textHeading,
          ),
          actionsIconTheme: IconThemeData(color: colorWhite),
        ),
      ),
      home: ProductListPage(),
    );
  }
}
