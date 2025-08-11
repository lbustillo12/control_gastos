import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:control_gastos/controllers/category_controller.dart';
import 'category_settings_page.dart';

class CategorySelectionPage extends StatelessWidget {
  final bool isIncome;
  CategorySelectionPage({super.key, required this.isIncome});

  final CategoryController categoryController = Get.find<CategoryController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isIncome ? "Seleccionar Ingreso" : "Seleccionar Gasto"),
      ),
      body: Obx(() {
        final categories = categoryController.getCategories(isIncome);
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: categories.length + 1,
          itemBuilder: (context, index) {
            if (index == categories.length) {
              // Botón Ajustes
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategorySettingsPage(isIncome: isIncome),
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.grey,
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                    SizedBox(height: 6),
                    Text("Añadir", style: TextStyle(color: Colors.black)),
                  ],
                ),
              );
            }

            final cat = categories[index];
            return GestureDetector(
              onTap: () {
                Navigator.pop(context, {'name': cat.name, 'icon': cat.icon});
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.yellow,
                    child: Icon(
                      IconData(cat.icon, fontFamily: 'MaterialIcons'),
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(cat.name, style: const TextStyle(color: Colors.black)),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
