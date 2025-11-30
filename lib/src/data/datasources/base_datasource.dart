import '../models/producto_model.dart';

abstract class BaseDatasource {
  Future<List<ProductoModel>> fetchProductos();
  Future<ProductoModel> createProductos(Map<String, dynamic> data);
  Future<ProductoModel> updateProductos(String id, Map<String, dynamic> data);
  Future<bool> deleteProductos(String id);
}
