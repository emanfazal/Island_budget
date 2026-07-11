import 'package:spender/features/add_budget/domain/usecases/add_budget.dart';
import 'package:spender/features/add_budget/domain/usecases/get_budgets.dart';
import 'package:spender/infrastructure/datasource.dart';

////********** END IMPORTS **********////

abstract class AddBudgetRemoteDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [AddBudgetUsecaseInput] is received to [addBudget] method as parameter
  /// [AddBudgetUsecaseOutput] is returned from [addBudget] method
  Future<AddBudgetUsecaseOutput> addBudget(AddBudgetUsecaseInput input);

  /// [GetBudgetsUsecaseInput] is received to [getBudgets] method as parameter
  /// [GetBudgetsUsecaseOutput] is returned from [getBudgets] method
  Future<GetBudgetsUsecaseOutput> getBudgets(GetBudgetsUsecaseInput input);

////********** END METHODS **********////
}
