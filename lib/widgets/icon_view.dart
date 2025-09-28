import 'package:flutter/material.dart';

class IconView extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final EdgeInsets? margin;
  final Function? onTap;

  const IconView({
    super.key,
    required this.icon,
    this.color,
    this.margin,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap?.call(),
      child: Container(
        margin: margin,
        child: Icon(
          icon,
          color: color,
        ),
      ),
    );
  }
}
