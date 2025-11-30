import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodel/producto_viewmodel.dart';
import '../../domain/entities/product_entity.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductoViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xFFF6EDF7),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER ELEGANTE MEJORADO
              _HeaderSection(
                onRegisterTap: () {
                  _showProductoForm(context, vm);
                },
              ),

              const SizedBox(height: 16),

              // SECCIÓN DE LISTA
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Inventario actual",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF4B3B3B),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              vm.loading
                  ? const Padding(
                padding: EdgeInsets.only(top: 40.0),
                child: CircularProgressIndicator(),
              )
                  : Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16.0, vertical: 8.0),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: vm.productos.isEmpty
                      ? const Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Text(
                      "No hay productos registrados.",
                      textAlign: TextAlign.center,
                    ),
                  )
                      : ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: vm.productos.length,
                    separatorBuilder: (_, __) =>
                    const Divider(height: 0),
                    itemBuilder: (_, i) {
                      final p = vm.productos[i];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        title: Text(
                          p.nombre,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          "Precio: \$${p.precio} • Stock: ${p.stock} • ${p.categoria}",
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                _showProductoForm(context, vm,
                                    producto: p);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () async {
                                final confirm =
                                await _confirmEliminar(
                                    context, p.nombre);
                                if (confirm == true) {
                                  await vm.eliminarProducto(p.id);
                                }
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // SOLO BOTÓN DE ACTUALIZAR (ya sin Email/Llamar director)
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20.0, vertical: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: const Color(0xFF4B3B3B),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => vm.cargarProductos(),
                        child: const Text(
                          "Actualiza Inventario",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              const Text(
                "© Compañía Mashibet | Todos los derechos reservados",
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      // FAB extra por si quieres usarlo también
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showProductoForm(context, vm),
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// HEADER TIPO “COMPAÑÍA ABC” MEJORADO
class _HeaderSection extends StatelessWidget {
  final VoidCallback onRegisterTap;

  const _HeaderSection({required this.onRegisterTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 40, bottom: 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF7F5539),
            Color(0xFFB08968),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Container(
          width: 340,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.96),
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 14,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2E5D5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.inventory_2_outlined,
                  size: 48,
                  color: Color(0xFF7F5539),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Compañía Mashibet",
                style: TextStyle(
                  color: Color(0xFF7F5539),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Seguimiento de inventario y productos",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.brown[600],
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7F5539),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    elevation: 5,
                  ),
                  onPressed: onRegisterTap,
                  child: const Text(
                    "Registrar nuevo producto",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// FORMULARIO PARA CREAR / EDITAR
void _showProductoForm(BuildContext context, ProductoViewModel vm,
    {ProductoEntity? producto}) {
  final isEdit = producto != null;

  final nombreCtrl = TextEditingController(text: producto?.nombre ?? '');
  final precioCtrl =
  TextEditingController(text: producto?.precio.toString() ?? '');
  final stockCtrl =
  TextEditingController(text: producto?.stock.toString() ?? '');
  final categoriaCtrl =
  TextEditingController(text: producto?.categoria ?? '');

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      return Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 16,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isEdit ? "Editar producto" : "Nuevo producto",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nombreCtrl,
              decoration: const InputDecoration(labelText: "Nombre"),
            ),
            TextField(
              controller: precioCtrl,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: "Precio"),
            ),
            TextField(
              controller: stockCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Stock"),
            ),
            TextField(
              controller: categoriaCtrl,
              decoration: const InputDecoration(labelText: "Categoría"),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  try {
                    final nombre = nombreCtrl.text.trim();
                    var precioText = precioCtrl.text.trim();
                    var stockText = stockCtrl.text.trim();
                    final categoria = categoriaCtrl.text.trim();

                    // Limpieza → eliminar $ y convertir coma a punto
                    precioText = precioText.replaceAll('\$', '').replaceAll(',', '.');

                    // Parse seguro
                    final precio = double.parse(precioText);
                    final stock = int.parse(stockText);

                    if (nombre.isEmpty || categoria.isEmpty) {
                      throw Exception("Nombre o categoría vacíos");
                    }

                    if (isEdit) {
                      final updated = ProductoEntity(
                        id: producto!.id,
                        nombre: nombre,
                        precio: precio,
                        stock: stock,
                        categoria: categoria,
                      );
                      await vm.editarProducto(producto.id, updated);
                    } else {
                      final nuevo = ProductoEntity(
                        id: '',
                        nombre: nombre,
                        precio: precio,
                        stock: stock,
                        categoria: categoria,
                      );
                      await vm.agregarProducto(nuevo);
                    }

                    Navigator.of(ctx).pop();
                  } catch (e) {
                    print("⚠ ERROR CREAR/EDITAR PRODUCTO: $e"); // ← Muestra el error real en consola

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Datos inválidos. Revisa los campos."),
                      ),
                    );
                  }
                },


                child: Text(isEdit ? "Guardar cambios" : "Crear producto"),
              ),
            ),
          ],
        ),
      );
    },
  );
}

/// DIÁLOGO DE CONFIRMACIÓN ELIMINAR
Future<bool?> _confirmEliminar(BuildContext context, String nombre) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: const Text("Eliminar producto"),
        content: Text("¿Seguro que deseas eliminar '$nombre'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text("Cancelar"),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(
              "Eliminar",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      );
    },
  );
}
