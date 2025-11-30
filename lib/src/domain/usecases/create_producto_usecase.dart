import '../entities/product_entity.dart';
import '../../data/repositories/base_repository.dart';

class CreateProductoUsecase {
  final BaseRepository repo;

  CreateProductoUsecase(this.repo);

  Future<ProductoEntity> call(ProductoEntity p) {
    return repo.createProductos(p);
  }
}
