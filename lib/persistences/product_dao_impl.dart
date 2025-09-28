import 'package:code_test/data/vos/product_vo.dart';
import 'package:code_test/persistences/product_dao.dart';
import 'package:code_test/values/hive_constants.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ProductDaoImpl extends ProductDao {
  static final ProductDaoImpl _instance = ProductDaoImpl._internal();

  factory ProductDaoImpl() => _instance;

  ProductDaoImpl._internal();

  /// Save [Single_Product]
  @override
  void saveProduct({required ProductVO? product}) {
    if (product != null) {
      getProductBox().put(product.id, product);
    }
  }

  @override
  void deleteProduct({required int productId}) {
    getProductBox().delete(productId);
  }

  /// Retrieve [Product_List]
  @override
  List<ProductVO> getAllProductList() => getProductBox().values.toList();

  /// Retrieve [Single_Product]
  @override
  ProductVO? getProductById({required int? productId}) =>
      getProductBox().get(productId);

  /// reactive programming
  @override
  Stream<void> getProductEventStream() => getProductBox().watch();

  /// Retrieve [Single_Product] as Stream
  @override
  Stream<ProductVO?> getProductByIdStream({required int? productId}) =>
      Stream.value(getProductById(productId: productId));

  /// Retrieve [Product_List] as Stream
  @override
  Stream<List<ProductVO>> getProductListStream() =>
      Stream.value(getAllProductList());

  /// Open [Product] box
  Box<ProductVO> getProductBox() => Hive.box(boxNameProductVO);

  /// Clear [Product] box
  @override
  void clearProductBox() async => getProductBox().clear();
}
