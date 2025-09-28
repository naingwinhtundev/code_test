import 'package:code_test/data/vos/product_vo.dart';

abstract class ProductDao {
  /// save Product
  void saveProduct({required ProductVO? product});

  void deleteProduct({required int productId});

  /// Retrieve [Product_List]
  List<ProductVO> getAllProductList();

  /// Retrieve [Single_Product]
  ProductVO? getProductById({required int? productId});

  /// reactive programming
  Stream<void> getProductEventStream();

  /// Retrieve [Product_List] as Stream
  Stream<List<ProductVO>> getProductListStream();

  /// Retrieve [Product_List] as Stream
  Stream<ProductVO?> getProductByIdStream({required int? productId});

  /// clear box
  void clearProductBox();
}