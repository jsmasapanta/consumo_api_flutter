import '../../domain/entities/product_entity.dart';
class ProductoModel extends ProductoEntity {
  ProductoModel({
    required super.id,
    required super.nombre,
    required super.precio,
    required super.stock,
    required super.categoria,});


//metodo Factory

  factory ProductoModel.fromJson(Map<String, dynamic>json){
    return ProductoModel(
        id: json ["id"],
        nombre: json ["nombre"],
        precio: json ["precio"],
        stock: json["stock"],
        categoria: json["categoria"]);
  }




}