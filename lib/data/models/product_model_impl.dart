import 'package:code_test/data/models/product_model.dart';
import 'package:code_test/data/vos/product_vo.dart';
import 'package:code_test/persistences/product_dao.dart';
import 'package:code_test/persistences/product_dao_impl.dart';
import 'package:stream_transform/stream_transform.dart';

class ProductModelImpl extends ProductModel {
  static final ProductModelImpl _instance = ProductModelImpl._internal();

  factory ProductModelImpl() => _instance;

  ProductModelImpl._internal();

  /// DAOs
  final ProductDao _mProductDao = ProductDaoImpl();

  @override
  void saveProduct({ProductVO? product}) =>
      _mProductDao.saveProduct(product: product);

  @override
  void deleteProduct({required int productId}) =>
      _mProductDao.deleteProduct(productId: productId);

  @override
  Stream<List<ProductVO>> getAllProductFromDatabase() => _mProductDao
      .getProductEventStream()
      .startWithStream(_mProductDao.getProductListStream())
      .map((event) => _mProductDao.getAllProductList());

  @override
  Stream<ProductVO?> getProductByIdFromDatabase({required int? productId}) =>
      _mProductDao
          .getProductEventStream()
          .startWithStream(
              _mProductDao.getProductByIdStream(productId: productId))
          .map((event) => _mProductDao.getProductById(productId: productId));
}
