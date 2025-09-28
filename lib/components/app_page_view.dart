import 'package:flutter/cupertino.dart';

class AppPageView extends StatefulWidget {
  final int? itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Axis axis;
  final Function(int)? onPageChange;

  const AppPageView({
    super.key,
    this.itemCount,
    required this.itemBuilder,
    this.axis = Axis.vertical,
    this.onPageChange,
  });

  @override
  State<AppPageView> createState() => _AppPageViewState();
}

class _AppPageViewState extends State<AppPageView> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      onPageChanged: (index) => widget.onPageChange?.call(index),
      scrollDirection: widget.axis,
      itemCount: widget.itemCount ?? 0,
      itemBuilder: (context, index) => widget.itemBuilder(context, index),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
