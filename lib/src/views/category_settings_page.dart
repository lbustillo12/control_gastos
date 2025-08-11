import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:control_gastos/controllers/category_controller.dart';

class CategorySettingsPage extends StatefulWidget {
  final bool isIncome;
  const CategorySettingsPage({super.key, required this.isIncome});

  @override
  State<CategorySettingsPage> createState() => _CategorySettingsPageState();
}

class _CategorySettingsPageState extends State<CategorySettingsPage> {
  final TextEditingController nameController = TextEditingController();
  int selectedIcon = Icons.category.codePoint;

  final CategoryController categoryController = Get.find<CategoryController>();

  final List<int> availableIcons = [
    Icons.shopping_cart.codePoint,
    Icons.restaurant.codePoint,
    Icons.phone.codePoint,
    Icons.sports_esports.codePoint,
    Icons.directions_car.codePoint,
    Icons.work.codePoint,
    Icons.attach_money.codePoint,
    Icons.card_giftcard.codePoint,
    Icons.pets.codePoint,
    Icons.home.codePoint,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Añadir categoría"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              if (nameController.text.trim().isEmpty) return;
              categoryController.addCategory(
                nameController.text.trim(),
                selectedIcon,
                widget.isIncome,
              );
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Nombre de la categoría",
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: availableIcons.length,
                itemBuilder: (context, index) {
                  final iconCode = availableIcons[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIcon = iconCode;
                      });
                    },
                    child: CircleAvatar(
                      backgroundColor:
                          selectedIcon == iconCode
                              ? Colors.yellow
                              : Colors.grey[300],
                      child: Icon(
                        IconData(iconCode, fontFamily: 'MaterialIcons'),
                        color: Colors.black,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
