import 'package:code_test/components/app_page_view.dart';
import 'package:code_test/widgets/image_view.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class ProductImageSectionView extends StatefulWidget {
  final List<String>? imageList;
  final double height;

  const ProductImageSectionView({
    super.key,
    required this.height,
    required this.imageList,
  });

  @override
  State<ProductImageSectionView> createState() =>
      _ProductImageSectionViewState();
}

class _ProductImageSectionViewState extends State<ProductImageSectionView> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        SizedBox(
          height: widget.height,
          child: AppPageView(
            itemCount: widget.imageList?.length,
            axis: Axis.horizontal,
            onPageChange: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemBuilder: (BuildContext context, int index) =>
                ImageView.network(imageUrl: widget.imageList?[index]),
          ),
        ),
        if (widget.imageList?.length != null &&
            (widget.imageList?.length ?? 0) > 1)
          DotsIndicator(
            dotsCount: widget.imageList?.length ?? 0,
            position: currentIndex.ceilToDouble(),
          ),
      ],
    );
  }
}
