import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/get_productos_usecase.dart';
import '../../domain/usecases/create_producto_usecase.dart';
import '../../domain/usecases/update_producto_usecase.dart';
import '../../domain/usecases/delete_producto_usecase.dart';
import 'base_viewmodel.dart';

class ProductoViewModel extends BaseViewModel {
  final GetProductosUsecase getProductosUsecase;
  final CreateProductoUsecase createProductoUsecase;
  final UpdateProductoUsecase updateProductoUsecase;
  final DeleteProductoUsecase deleteProductoUsecase;

  List<ProductoEntity> productos = [];

  ProductoViewModel(
      this.getProductosUsecase,
      this.createProductoUsecase,
      this.updateProductoUsecase,
      this.deleteProductoUsecase,
      );

  Future<void> cargarProductos() async {
    try {
      setLoading(true);
      productos = await getProductosUsecase();
    } catch (e) {
      // Para ver errores en consola
      // ignore: avoid_print
      print('Error al cargar productos: $e');
    } finally {
      setLoading(false);
    }
  }

  Future<void> agregarProducto(ProductoEntity p) async {
    await createProductoUsecase(p);
    await cargarProductos();
  }

  Future<void> editarProducto(String id, ProductoEntity p) async {
    await updateProductoUsecase(id, p);
    await cargarProductos();
  }

  Future<void> eliminarProducto(String id) async {
    await deleteProductoUsecase(id);
    await cargarProductos();
  }
}
