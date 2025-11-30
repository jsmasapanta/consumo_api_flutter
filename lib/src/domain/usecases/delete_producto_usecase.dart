import '../entities/product_entity.dart';
import '../../data/repositories/base_repository.dart';

class DeleteProductoUsecase{
  final BaseRepository repo;

  DeleteProductoUsecase(this.repo);

  //future
  Future<bool> call(String id){
    return repo.deleteProductos(id);

  }
}
