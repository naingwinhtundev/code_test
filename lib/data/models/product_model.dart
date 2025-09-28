import 'package:code_test/data/vos/product_vo.dart';

abstract class ProductModel {
  /// Network
  /// Create and Update post
  void saveProduct({ProductVO? product});

  void deleteProduct({required int productId});

  /// From Local Database(Hive)
  /// Get [Product] From Database
  Stream<List<ProductVO>> getAllProductFromDatabase();

  Stream<ProductVO?> getProductByIdFromDatabase({required int? productId});
}
