import 'package:code_test/values/hive_constants.dart';
import 'package:hive/hive.dart';

part 'product_vo.g.dart';

@HiveType(typeId: hiveTypeIdProductVO, adapterName: "ProductVOAdapter")
class ProductVO {
  @HiveField(0)
  int id;

  @HiveField(1)
  String? name;

  @HiveField(2)
  double? price;

  @HiveField(3)
  List<String>? images;

  @HiveField(4)
  String? description;

  @HiveField(5)
  String? link;

  @HiveField(6)
  bool? isFavorite;

  @HiveField(7)
  bool? isAddedToCart;

  @HiveField(8)
  int? quantity;

  ProductVO({
    required this.id,
    this.name,
    this.price,
    this.images,
    this.description,
    this.link,
    this.isFavorite,
    this.isAddedToCart,
    this.quantity,
  });

  ProductVO copyWith(
      {int? id,
      String? name,
      double? price,
      List<String>? images,
      String? description,
      String? link,
      bool? isFavorite,
      bool? isAddedToCart,
      int? quantity}) {
    return ProductVO(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      images: images ?? this.images,
      description: description ?? this.description,
      link: link ?? this.link,
      isFavorite: isFavorite ?? this.isFavorite,
      isAddedToCart: isAddedToCart ?? this.isAddedToCart,
      quantity: quantity ?? this.quantity,
    );
  }
}
