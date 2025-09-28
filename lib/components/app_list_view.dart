import 'package:flutter/cupertino.dart';

class AppListView extends StatefulWidget {
  final int? itemCount;
  final EdgeInsetsGeometry? padding;
  final IndexedWidgetBuilder itemBuilder;
  final Axis axis;
  final bool shrinkWrap;
  final ScrollPhysics? physics;

  const AppListView({
    super.key,
    required this.itemCount,
    this.padding,
    required this.itemBuilder,
    this.axis = Axis.vertical,
    this.shrinkWrap = false,
    this.physics,
  });

  @override
  State<AppListView> createState() => _AppListViewState();
}

class _AppListViewState extends State<AppListView> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: widget.shrinkWrap,
      physics: widget.physics,
      scrollDirection: widget.axis,
      padding: widget.padding,
      itemCount: widget.itemCount ?? 0,
      itemBuilder: widget.itemBuilder,
    );
  }
}
