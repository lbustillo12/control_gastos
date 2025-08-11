import 'package:get/get.dart';
import 'package:flutter/material.dart';

class Category {
  String name;
  int icon;
  bool isIncome;

  Category({required this.name, required this.icon, required this.isIncome});
}

class CategoryController extends GetxController {
  var categories = <Category>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Categorías por defecto
    categories.addAll([
      Category(
        name: "Compras",
        icon: Icons.shopping_cart.codePoint,
        isIncome: false,
      ),
      Category(
        name: "Alimentos",
        icon: Icons.restaurant.codePoint,
        isIncome: false,
      ),
      Category(
        name: "Salario",
        icon: Icons.attach_money.codePoint,
        isIncome: true,
      ),
    ]);
  }

  List<Category> getCategories(bool isIncome) {
    return categories.where((cat) => cat.isIncome == isIncome).toList();
  }

  void addCategory(String name, int icon, bool isIncome) {
    categories.add(Category(name: name, icon: icon, isIncome: isIncome));
  }
}
