import '../entities/product_entity.dart';
import '../../data/repositories/base_repository.dart';

class UpdateProductoUsecase {
  final BaseRepository repo;

  UpdateProductoUsecase(this.repo);

  Future<ProductoEntity> call(String id, ProductoEntity p) {
    return repo.updateProductos(id, p);
  }
}
