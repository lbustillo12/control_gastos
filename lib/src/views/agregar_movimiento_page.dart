import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:control_gastos/controllers/movements_controller.dart';
import 'category_selection_page.dart';

class AgregarMovimientoPage extends StatefulWidget {
  const AgregarMovimientoPage({super.key});

  @override
  State<AgregarMovimientoPage> createState() => _AgregarMovimientoPageState();
}

class _AgregarMovimientoPageState extends State<AgregarMovimientoPage> {
  bool isIncome = false;
  String category = '';
  int icon = Icons.category.codePoint;
  DateTime fecha = DateTime.now();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  // Errores inline
  String? amountError;
  String? categoryError;

  final movementsController = Get.find<MovementsController>();

  @override
  void dispose() {
    amountController.dispose();
    noteController.dispose();
    super.dispose();
  }

  void _showErrorDialog(List<String> errores) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Revisa los siguientes errores'),
            content: Text(errores.join('\n')),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  /// Normaliza y parsea la cantidad (acepta coma o punto)
  double? _parseAmount(String text) {
    final cleaned = text.trim().replaceAll(',', '.');
    return double.tryParse(cleaned);
  }

  /// Valida los inputs, mantiene errores inline y muestra diálogo si hay fallos.
  bool _validateInputs() {
    final errores = <String>[];

    final amountText = amountController.text.trim();
    if (amountText.isEmpty) {
      amountError = 'Ingresa una cantidad';
      errores.add('Ingresa una cantidad.');
    } else {
      final parsed = _parseAmount(amountText);
      if (parsed == null) {
        amountError = 'La cantidad debe ser un número válido';
        errores.add('La cantidad debe ser un número válido.');
      } else if (parsed <= 0) {
        amountError = 'La cantidad debe ser mayor que 0';
        errores.add('La cantidad debe ser mayor que 0.');
      } else {
        amountError = null;
      }
    }

    if (category.isEmpty) {
      categoryError = 'Selecciona una categoría';
      errores.add('Selecciona una categoría.');
    } else {
      categoryError = null;
    }

    setState(() {}); // actualizar errores inline

    if (errores.isNotEmpty) {
      _showErrorDialog(errores);
      return false;
    }
    return true;
  }

  void _onSavePressed() {
    if (!_validateInputs()) return;

    // safe parse (ya validado)
    final amount = _parseAmount(amountController.text.trim()) ?? 0;

    movementsController.addMovement(
      Movement(
        category: category,
        amount: amount,
        date: fecha,
        isIncome: isIncome,
        note: noteController.text,
        icon: icon,
      ),
    );

    // cerrar la página (puedes mostrar un SnackBar en la pantalla anterior si quieres)
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final toggleFillColor = isIncome ? Colors.green : Colors.red;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Agregar Movimiento"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _onSavePressed,
        icon: const Icon(Icons.check),
        label: const Text("Guardar"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Tipo de movimiento
            ToggleButtons(
              borderRadius: BorderRadius.circular(12),
              selectedColor: Colors.white,
              fillColor: toggleFillColor,
              isSelected: [!isIncome, isIncome],
              onPressed: (index) {
                setState(() {
                  isIncome = index == 1;
                  // al cambiar tipo, limpiar categoria para forzar re-selección si aplica
                  category = '';
                  icon = Icons.category.codePoint;
                  categoryError = null;
                });
              },
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text("Gasto", style: TextStyle(fontSize: 16)),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text("Ingreso", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Selección de categoría (muestra error en subtitle si aplica)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.grey[300],
                  child: Icon(IconData(icon, fontFamily: 'MaterialIcons')),
                ),
                title: Text(
                  category.isEmpty ? "Seleccionar Categoría" : category,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: category.isEmpty ? Colors.grey : Colors.black,
                  ),
                ),
                subtitle:
                    categoryError != null
                        ? Text(
                          categoryError!,
                          style: const TextStyle(color: Colors.red),
                        )
                        : null,
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategorySelectionPage(isIncome: isIncome),
                    ),
                  );
                  if (result != null) {
                    setState(() {
                      category = result['name'];
                      icon = result['icon'];
                      categoryError = null; // limpiar error
                    });
                  }
                },
              ),
            ),
            const SizedBox(height: 20),

            // Campo cantidad (con error inline)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 6,
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: amountController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        labelText: "Cantidad",
                        prefixIcon: const Icon(Icons.attach_money),
                        // si hay error inline, lo mostramos cambiando el label style (opcional)
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (val) {
                        final parsed = _parseAmount(val);
                        setState(() {
                          if (val.trim().isEmpty) {
                            amountError = 'Ingresa una cantidad';
                          } else if (parsed == null) {
                            amountError =
                                'La cantidad debe ser un número válido';
                          } else if (parsed <= 0) {
                            amountError = 'La cantidad debe ser mayor que 0';
                          } else {
                            amountError = null;
                          }
                        });
                      },
                    ),
                    if (amountError != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 6, left: 6),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            amountError!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Campo nota (opcional)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  controller: noteController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    labelText: "Nota (opcional)",
                    prefixIcon: Icon(Icons.note),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Selector de fecha
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.calendar_today),
                title: Text(
                  "Fecha: ${fecha.day}/${fecha.month}/${fecha.year}",
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                onTap: () async {
                  final pickedDate = await showDatePicker(
                    context: context,
                    initialDate: fecha,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (pickedDate != null) {
                    setState(() => fecha = pickedDate);
                  }
                },
              ),
            ),

            const SizedBox(
              height: 80,
            ), // espacio para que el FAB no cubra contenido
          ],
        ),
      ),
    );
  }
}
