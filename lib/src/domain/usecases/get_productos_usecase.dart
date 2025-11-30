import '../entities/product_entity.dart';
import '../../data/repositories/base_repository.dart';

class GetProductosUsecase{
  final BaseRepository repo;

  GetProductosUsecase(this.repo);

  //future
Future<List<ProductoEntity>> call(){
  return repo.getProductos();

}
}
