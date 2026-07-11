// features/add_budget/domain/models/budget_model.dart
import 'package:spender/features/add_budget/domain/models/category_budget_model.dart';

class BudgetModel {
  final String? id;
  final String? userId;
  final num? amount;
  final String? budgetMonth;
  final List<CategoryBudgetModel> categoryBudgets;

  const BudgetModel({
    required this.categoryBudgets,
    this.id,
    this.userId,
    this.amount,
    this.budgetMonth,
  });

  /// to json
  Map<String, dynamic> toJson() => {
        "userId": userId,
        "amount": amount,
        "budgetMonth": budgetMonth,
        "categoryBudgets": categoryBudgets.map((e) => e.toJson()).toList(),
      };

  /// from json
  factory BudgetModel.fromJson(Map<String, dynamic> json) => BudgetModel(
        id: json["id"],
        userId: json["userId"],
        amount: json["amount"],
        budgetMonth: json["budgetMonth"],
        categoryBudgets: (json["categoryBudgets"] as List)
            .map((e) => CategoryBudgetModel.fromJson(e))
            .toList(),
      );

  /// copy with
  BudgetModel copyWith({
    String? id,
    String? userId,
    num? amount,
    String? budgetMonth,
    List<CategoryBudgetModel>? categoryBudgets,
  }) =>
      BudgetModel(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        amount: amount ?? this.amount,
        budgetMonth: budgetMonth ?? this.budgetMonth,
        categoryBudgets: categoryBudgets ?? this.categoryBudgets,
      );
}
