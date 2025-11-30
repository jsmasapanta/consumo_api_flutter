import '../../domain/entities/product_entity.dart';
import '../datasources/base_datasource.dart';
import '../models/producto_model.dart';
import 'base_repository.dart';

class ProductoRepositoryImpl implements BaseRepository{
  final BaseDatasource ds;
  ProductoRepositoryImpl(this.ds);

  @override
  Future<List<ProductoEntity>> getProductos() {
   return ds.fetchProductos(); //llamar al datasource



  }

  @override
  Future<ProductoEntity> createProductos(ProductoEntity p) {
    return ds.createProductos({
      "nombre": p.nombre,
      "precio": p.precio,
      "stock": p.stock,
      "categoria": p.categoria,
    });
  }

  @override
  Future<bool> deleteProductos(String id) {
    return ds.deleteProductos(id);
  }

  @override
  Future<ProductoEntity> updateProductos(String id, ProductoEntity p) {
    return ds.updateProductos(id, {
      "nombre": p.nombre,
      "precio": p.precio,
      "stock": p.stock,
      "categoria": p.categoria,
    });

  }


}