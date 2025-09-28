import 'package:flutter/material.dart';

extension NavigatorExtension on BuildContext {
  void pushToNextPage({required Widget nextPage}) => Navigator.of(this).push(
        MaterialPageRoute(
          builder: (BuildContext context) => nextPage,
        ),
      );

  void popBack() => Navigator.of(this).pop();
}

extension SnackBarExtension on BuildContext {
  void showMessageBar({required String message}) =>
      ScaffoldMessenger.of(this).showSnackBar(SnackBar(content: Text(message)));
}
