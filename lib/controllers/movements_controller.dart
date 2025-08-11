import 'package:get/get.dart';

class Movement {
  final String category;
  final double amount;
  final DateTime date;
  final bool isIncome;
  final String? note;
  final int icon;

  Movement({
    required this.category,
    required this.amount,
    required this.date,
    required this.isIncome,
    this.note,
    required this.icon,
  });
}

class MovementsController extends GetxController {
  var movements = <Movement>[].obs;

  void addMovement(Movement movement) {
    movements.add(movement);
  }

  double get totalIncome =>
      movements.where((m) => m.isIncome).fold(0, (sum, m) => sum + m.amount);

  double get totalExpenses =>
      movements.where((m) => !m.isIncome).fold(0, (sum, m) => sum + m.amount);

  double get balance => totalIncome - totalExpenses;
}
