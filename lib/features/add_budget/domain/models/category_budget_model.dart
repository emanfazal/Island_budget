// features/add_budget/domain/models/category_budget_model.dart
import 'package:spender/util/enums/app_enums.dart';

class CategoryBudgetModel {
  final CategoryGroup categoryGroup;
  final double amount;

  CategoryBudgetModel({required this.categoryGroup, required this.amount});

  /// to json
  Map<String, dynamic> toJson() => {
        "categoryGroup": categoryGroup.name,
        "amount": amount,
        "subCategories":
            CategoryEnum.getByGroup(categoryGroup).map((e) => e.name).toList()
      };

  /// from json
  factory CategoryBudgetModel.fromJson(Map<String, dynamic> json) =>
      CategoryBudgetModel(
        categoryGroup: CategoryGroup.values.firstWhere(
          (group) => group.name == json['categoryGroup'],
          orElse: () => CategoryGroup.other,
        ),
        amount: json['amount'],
      );

  /// copy with
  CategoryBudgetModel copyWith(
          {CategoryGroup? categoryGroup, double? amount}) =>
      CategoryBudgetModel(
          categoryGroup: categoryGroup ?? this.categoryGroup,
          amount: amount ?? this.amount);
}
